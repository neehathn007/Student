import SwiftUI

struct AdminDashboardView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var showingSidebar = false
    @State private var currentPage: AdminPage = .createUser
    @State private var showingLogoutAlert = false
    
    var body: some View {
        NavigationView {
            ZStack {
                // Main Content
                VStack {
                    // Top Navigation Bar
                    HStack {
                        Button(action: { showingSidebar.toggle() }) {
                            Image(systemName: "person.circle")
                                .font(.title2)
                                .foregroundColor(.orange)
                        }
                        
                        Spacer()
                        
                        Text(currentPage.title)
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        Spacer()
                        
                        // Placeholder for symmetry
                        Image(systemName: "person.circle")
                            .font(.title2)
                            .opacity(0)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    
                    // Page Content
                    getCurrentPage()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                
                // Sidebar Overlay
                if showingSidebar {
                    Color.black.opacity(0.3)
                        .ignoresSafeArea()
                        .onTapGesture { showingSidebar = false }
                    
                    HStack {
                        AdminSidebarView(
                            currentPage: $currentPage,
                            showingSidebar: $showingSidebar,
                            onLogout: { showingLogoutAlert = true }
                        )
                        Spacer()
                    }
                    .transition(.move(edge: .leading))
                }
            }
            .navigationBarHidden(true)
        }
        .animation(.easeInOut, value: showingSidebar)
        .alert("Logout", isPresented: $showingLogoutAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Logout", role: .destructive) {
                presentationMode.wrappedValue.dismiss()
            }
        } message: {
            Text("Are you sure you want to logout?")
        }
    }
    
    // MARK: - Function to return current page as AnyView
    private func getCurrentPage() -> AnyView {
        switch currentPage {
        case .createUser: return AnyView(CreateUserView())
        case .notifications: return AnyView(AdminNotificationsPanelView())
        case .profileCreation: return AnyView(ProfileCreationView())
        case .surveyReport: return AnyView(SurveyReportView())
        }
    }
}

// MARK: - Admin Pages
enum AdminPage: CaseIterable {
    case createUser, notifications, profileCreation, surveyReport
    
    var title: String {
        switch self {
        case .createUser: return "Create User"
        case .notifications: return "Notifications"
        case .profileCreation: return "Profile Creation"
        case .surveyReport: return "Survey Report"
        }
    }
    
    var icon: String {
        switch self {
        case .createUser: return "person.badge.plus"
        case .notifications: return "bell"
        case .profileCreation: return "person.text.rectangle"
        case .surveyReport: return "chart.bar"
        }
    }
}
