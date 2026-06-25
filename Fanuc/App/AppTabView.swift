import SwiftUI
import SwiftData

enum AppTab: String, Hashable {
    case dashboard
    case learn
    case guides
    case robot
    case simulator
}

struct AppTabView: View {
    @State private var selectedTab: AppTab = .dashboard
    @State private var simulatorViewModel = SimulatorViewModel()
    @Environment(\.modelContext) private var modelContext

    @AppStorage("lastSelectedTab") private var lastSelectedTab: String = AppTab.dashboard.rawValue
    @AppStorage("rememberLastTab") private var rememberLastTab: Bool = true
    @AppStorage("defaultPendantStyle") private var defaultPendantStyle: Bool = false
    @AppStorage("defaultTrainingMode") private var defaultTrainingMode: Bool = false

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                DashboardView(selectedTab: $selectedTab)
            }
            .tabItem {
                Label("Dashboard", systemImage: "house.fill")
            }
            .tag(AppTab.dashboard)

            NavigationStack {
                LearnView()
            }
            .tabItem {
                Label("Learn", systemImage: "book.fill")
            }
            .tag(AppTab.learn)

            NavigationStack {
                ProgrammingGuideListView()
            }
            .tabItem {
                Label("Guides", systemImage: "wrench.and.screwdriver")
            }
            .tag(AppTab.guides)

            NavigationStack {
                RobotJogView(viewModel: simulatorViewModel)
            }
            .background(Color(.systemBackground).ignoresSafeArea())
            .tabItem {
                Label("Robot", systemImage: "move.3d")
            }
            .tag(AppTab.robot)

            NavigationStack {
                SimulatorView(viewModel: simulatorViewModel)
            }
            .tabItem {
                Label("Pendant", systemImage: "gamecontroller.fill")
            }
            .tag(AppTab.simulator)
        }
        .tint(.fanucYellow)
        .onChange(of: selectedTab) { _, newTab in
            lastSelectedTab = newTab.rawValue
        }
        .task {
            simulatorViewModel.modelContext = modelContext
            simulatorViewModel.loadSavedPrograms()
            simulatorViewModel.useClassicPendant = defaultPendantStyle
            simulatorViewModel.isTrainingMode = defaultTrainingMode
            if rememberLastTab, let restored = AppTab(rawValue: lastSelectedTab) {
                selectedTab = restored
            }
            DashboardViewModel().cleanupOrphanedProgress(modelContext: modelContext)
        }
    }
}
