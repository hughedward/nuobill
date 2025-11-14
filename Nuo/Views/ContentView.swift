import SwiftUI

struct ContentView: View {
    @AppStorage("showWelcomeScreen") private var showWelcomeScreen = true

    var body: some View {
        if showWelcomeScreen {
            WelcomeView {
                showWelcomeScreen = false
            }
        } else {
            MainTabView()
        }
    }
}

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }

            AllBillsView()
                .tabItem {
                    Image(systemName: "list.bullet")
                    Text("Bills")
                }

            AnalysisView()
                .tabItem {
                    Image(systemName: "chart.pie")
                    Text("Analysis")
                }

            MyView()
                .tabItem {
                    Image(systemName: "person")
                    Text("Me")
                }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
