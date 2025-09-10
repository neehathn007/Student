import SwiftUI

struct StudentDashboardView: View {
    @Binding var isLoggedIn: Bool   // <-- control login state
    
    @State private var showingSidebar = false
    @State private var showingTaskPage = false
    @State private var showingAdminNotifications = false
    @State private var showingTeacherMessages = false
    @State private var currentPage: DashboardPage = .home
    @State private var showingLogoutAlert = false   // ✅ added
    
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
                                .foregroundColor(.blue)
                        }
                        
                        Spacer()
                        
                        Text(currentPage.title)
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        Spacer()
                        
                        HStack(spacing: 15) {
                            Button(action: { showingTaskPage = true }) {
                                Image(systemName: "list.clipboard")
                                    .font(.title3)
                                    .foregroundColor(.blue)
                            }
                            
                            Button(action: { showingAdminNotifications = true }) {
                                Image(systemName: "bell")
                                    .font(.title3)
                                    .foregroundColor(.blue)
                            }
                            
                            Button(action: { showingTeacherMessages = true }) {
                                Image(systemName: "message")
                                    .font(.title3)
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    
                    // Page Content
                    currentPageView
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                
                // Sidebar Overlay
                if showingSidebar {
                    Color.black.opacity(0.3)
                        .ignoresSafeArea()
                        .onTapGesture { showingSidebar = false }
                    
                    HStack {
                        SidebarView(
                            currentPage: $currentPage,
                            showingSidebar: $showingSidebar,
                            onLogout: { showingLogoutAlert = true } // ✅ show alert
                        )
                        Spacer()
                    }
                    .transition(.move(edge: .leading))
                }
            }
        }
        .navigationBarHidden(true)
        .animation(.easeInOut, value: showingSidebar)
        .sheet(isPresented: $showingTaskPage) { TaskPageView() }
        .sheet(isPresented: $showingAdminNotifications) { AdminNotificationsView() }
        .sheet(isPresented: $showingTeacherMessages) { TeacherMessagesView() }
        .alert("Logout", isPresented: $showingLogoutAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Logout", role: .destructive) {
                isLoggedIn = false   // ✅ back to LoginView
            }
        } message: {
            Text("Are you sure you want to logout?")
        }
    }
    
    @ViewBuilder
    private var currentPageView: some View {
        switch currentPage {
        case .home: HomePageView()
        case .profile: ProfileView()
        case .enrollment: EnrollmentView()
        case .courses: CoursesView()
        case .survey: SurveyView()
        case .about: AboutView()
        }
    }
}

enum DashboardPage: CaseIterable {
    case home, profile, enrollment, courses, survey, about
    
    var title: String {
        switch self {
        case .home: return "Home"
        case .profile: return "Profile"
        case .enrollment: return "Enrollment"
        case .courses: return "Courses"
        case .survey: return "Survey"
        case .about: return "About"
        }
    }
    
    var icon: String {
        switch self {
        case .home: return "house"
        case .profile: return "person"
        case .enrollment: return "plus.circle"
        case .courses: return "book"
        case .survey: return "doc.text"
        case .about: return "info.circle"
        }
    }
}

