from concurrent.futures import ThreadPoolExecutor
from http.server import ThreadingHTTPServer
import sys
from pathlib import Path
import threading
import unittest
from urllib.error import HTTPError
from urllib.request import urlopen

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from server import Preview


class PreviewTests(unittest.TestCase):
    def setUp(self):
        server = ThreadingHTTPServer(("127.0.0.1", 0), Preview)
        worker = threading.Thread(target=server.serve_forever)
        worker.start()
        self.addCleanup(server.server_close)
        self.addCleanup(worker.join)
        self.addCleanup(server.shutdown)
        self.url = f"http://127.0.0.1:{server.server_port}"

    def test_reconnect_returns_fresh_synthetic_page(self):
        def fetch(_):
            with urlopen(self.url, timeout=5) as response:
                self.assertEqual(response.headers["Cache-Control"], "no-store")
                self.assertIn("default-src 'none'", response.headers["Content-Security-Policy"])
                return response.read()
        with ThreadPoolExecutor(max_workers=4) as pool:
            pages = list(pool.map(fetch, range(12)))
        self.assertEqual(len(set(pages)), 1)
        self.assertIn(b"example.invalid", pages[0])

    def test_private_paths_unavailable(self):
        for path in ("/server.py", "/.git/config", "/approve"):
            with self.assertRaises(HTTPError) as err:
                urlopen(self.url + path)
            self.assertEqual(err.exception.code, 404)
