//! In-memory policy prototype. Not a production authentication server.
#[derive(Debug, PartialEq, Eq)]
pub enum Action { ReadProfile, UpdateProfile }
#[derive(Debug)]
pub struct Grant { pub subject: String, pub audience: String, pub action: Action, pub issued_at: u64, pub expires_at: u64, pub revoked: bool }
impl Grant {
    pub fn permits(&self, subject: &str, audience: &str, action: &Action, now: u64) -> bool {
        !self.revoked && self.subject == subject && self.audience == audience && &self.action == action && now >= self.issued_at && now < self.expires_at && self.expires_at.saturating_sub(self.issued_at) <= 3600
    }
}
#[cfg(test)] mod tests { use super::*;
    #[test] fn limits() { let mut g = Grant { subject:"agent".into(), audience:"business.google.com".into(), action:Action::ReadProfile, issued_at:100, expires_at:200, revoked:false }; assert!(g.permits("agent","business.google.com",&Action::ReadProfile,100)); assert!(!g.permits("agent","business.google.com",&Action::ReadProfile,200)); assert!(!g.permits("agent","business.google.com",&Action::UpdateProfile,120)); assert!(!g.permits("other","business.google.com",&Action::ReadProfile,120)); assert!(!g.permits("agent","example.com",&Action::ReadProfile,120)); g.revoked=true; assert!(!g.permits("agent","business.google.com",&Action::ReadProfile,120)); }
}

/// Returns a permitted local approval duration in seconds, or zero for an unknown request.
/// IDs describe the bundled demo fixture. They are never accepted from an external caller.
#[no_mangle]
pub extern "C" fn janus_demo_duration(requester: u32, destination: u32, action: u32, minutes: u32) -> u32 {
    match (requester, destination, action, minutes) {
        (1, 1, 1, 5 | 15 | 30 | 60) => minutes * 60,
        _ => 0,
    }
}

#[cfg(test)]
mod demo_tests {
    use super::*;
    #[test]
    fn rejects_unknown_request_fields() {
        for duration in [5, 15, 30, 60] {
            assert_eq!(janus_demo_duration(1, 1, 1, duration), duration * 60);
        }
        for fields in [(0,1,1,5), (1,0,1,5), (1,1,2,5), (1,1,1,0), (1,1,1,61)] {
            assert_eq!(janus_demo_duration(fields.0,fields.1,fields.2,fields.3),0);
        }
    }
}
