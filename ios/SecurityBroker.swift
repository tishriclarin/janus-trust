import SwiftUI
import LocalAuthentication
import AuthenticationServices

@main struct SecurityBrokerApp: App {
    var body: some Scene { WindowGroup {
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--synthetic-demo") { BrokerView() }
        else { UnprovisionedView() }
        #else
        UnprovisionedView()
        #endif
    } }
}

struct BrokerView: View {
    @State private var attempt: UUID?
    @State private var minutes = 15
    @State private var status = "No authorization granted"
    @State private var expiry: Date? = nil
    @Environment(\.scenePhase) private var scenePhase
    var body: some View {
        NavigationStack {
            Form {
                Section("Local demonstration only") {
                    Text("Requesting app: JanusTrust local demo")
                    Text("Destination: business.google.com")
                    Text("Requested action: review business profile")
                    Picker("Duration", selection: $minutes) {
                        ForEach([5, 15, 30, 60], id: \.self) { Text("\($0) minutes").tag($0) }
                    }
                    Button("Approve with Face ID") { approve() }.disabled(attempt != nil)
                    Button("Revoke local approval", role: .destructive) { revoke() }
                    Text(status)
                    if let expiry { TimelineView(.periodic(from: .now, by: 1)) { context in
                        Text(expiry > context.date ? "Local approval remaining: \(Int(max(0, expiry.timeIntervalSince(context.date)))) seconds" : "Local approval expired")
                    } }
                }
                Section("Credential provider") {
                    Text("Select Apple Passwords in iOS AutoFill settings. The app never reads or imports your password database.")
                    Link("Open Google in your default browser", destination: URL(string: "https://business.google.com/")!)
                    Text("Opening Google does not authorize ChatGPT or transfer a browser session.")
                }
            }.navigationTitle("JanusTrust")
            .onChange(of: scenePhase) { _, phase in if phase == .background { revoke() } }
        }
    }
    private func revoke() { attempt = nil; expiry = nil; status = "No authorization granted" }
    private func approve() {
        let context = LAContext()
        var error: NSError?
        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) else { status = "Biometrics unavailable"; return }
        let duration = minutes
        let seconds = janus_demo_duration(1, 1, 1, UInt32(duration))
        guard seconds > 0 else { revoke(); return }
        let id = UUID()
        attempt = id
        Task { @MainActor in
            do {
                let approved = try await context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: "Approve a local demonstration for \(duration) minutes")
                guard attempt == id else { return }
                attempt = nil
                if approved && scenePhase != .background { expiry = Date().addingTimeInterval(Double(seconds)); status = "Local demo approved; no external access granted" }
            } catch { guard attempt == id else { return }; revoke(); status = "Approval cancelled or denied" }
        }
    }
}

struct UnprovisionedView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Broker status") {
                    Label("Not configured", systemImage: "lock.shield")
                    Text("No authorization granted")
                    Text("External access is disabled until secure provisioning is implemented and approved.")
                }
                Section("Registry") {
                    LabeledContent("Registered applications", value: "0")
                    LabeledContent("Connected accounts", value: "0")
                    LabeledContent("Active grants", value: "0")
                    LabeledContent("Provisioned identities", value: "0")
                }
                Section("Security") {
                    Text("No credentials or production keys are configured.")
                }
            }.navigationTitle("Janus Trust")
        }
    }
}
