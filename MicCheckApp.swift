//
// Copyright iOS Mastery.
// All Rights Reserved.


import SwiftUI

@main
struct MicCheckApp: App {
    @State var vm: VM = VM()
    
    var body: some Scene {
        WindowGroup {
            ContentView(manager: $vm)
        }
    }
}
