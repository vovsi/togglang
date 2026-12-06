import AppKit

// The app used to ship as KeyboardSwitcher; carry the user's settings over
// from that bundle id on the first launch under the new one.
let legacyDefaultsDomain = "com.local.KeyboardSwitcher"
if let bundleID = Bundle.main.bundleIdentifier,
   UserDefaults.standard.persistentDomain(forName: bundleID) == nil,
   let legacy = UserDefaults.standard.persistentDomain(forName: legacyDefaultsDomain) {
    UserDefaults.standard.setPersistentDomain(legacy, forName: bundleID)
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
