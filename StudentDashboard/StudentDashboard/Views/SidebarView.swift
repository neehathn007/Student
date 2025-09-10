import SwiftUI

struct SidebarView: View {
    @Binding var currentPage: DashboardPage
    @Binding var showingSidebar: Bool
    var onLogout: () -> Void   // ✅ added this
    
    var body: some View {
        VStack {
            // Header
            VStack {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.blue)
                    .padding(.top, 20)
                
                Text("Student Dashboard")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .padding(.bottom, 20)
            }
            .padding()
            .background(Color.blue.opacity(0.1))
            
            // Navigation Items
            VStack(spacing: 0) {
                ForEach(DashboardPage.allCases, id: \.self) { page in
                    Button(action: {
                        currentPage = page
                        showingSidebar = false
                    }) {
                        HStack {
                            Image(systemName: page.icon)
                                .font(.title3)
                                .foregroundColor(currentPage == page ? .white : .blue)
                                .frame(width: 25)
                            
                            Text(page.title)
                                .font(.body)
                                .foregroundColor(currentPage == page ? .white : .primary)
                            
                            Spacer()
                        }
                        .padding()
                        .background(currentPage == page ? Color.blue : Color.clear)
                    }
                }
            }
            
            Spacer()
            
            // Logout Button
            Button(action: {
                showingSidebar = false
                onLogout()   // ✅ now works
            }) {
                HStack {
                    Image(systemName: "arrow.right.square")
                        .font(.title3)
                        .foregroundColor(.red)
                        .frame(width: 25)
                    
                    Text("Logout")
                        .font(.body)
                        .foregroundColor(.red)
                    
                    Spacer()
                }
                .padding()
            }
            .padding(.bottom, 30)
        }
        .frame(width: 250)
        .background(Color.white)
        .shadow(radius: 5)
    }
}
