import SwiftUI

@main struct MyApp: App {
    @StateObject private var store = UserStore()

       var body: some Scene {
           WindowGroup {
               Group {
                   if store.isLoggedIn {
                       HomeView()
                   } else {
                       OnboardingView()
                   }
               }
               .environmentObject(store)
               .preferredColorScheme(.light)
           }
       }
}
