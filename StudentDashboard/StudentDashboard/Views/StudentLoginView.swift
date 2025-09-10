import SwiftUI

struct StudentLoginView: View {
    @State private var regno = ""
    @State private var password = ""
    @State private var showingDashboard = false
    @State private var isLoggedIn = false   // ✅ Add this

    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            Text("Student Login")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.blue)
            
            VStack(spacing: 20) {
                TextField("Registration Number", text: $regno)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .font(.title3)
                
                SecureField("Password", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .font(.title3)
                
                Button(action: {
                    if !regno.isEmpty && !password.isEmpty {
                        isLoggedIn = true       // ✅ update login state
                        showingDashboard = true
                    }
                }) {
                    Text("Login")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.blue)
                        .cornerRadius(10)
                }
            }
            .padding(.horizontal, 40)
            
            Spacer()
        }
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $showingDashboard) {
            StudentDashboardView(isLoggedIn: $isLoggedIn)   // ✅ Pass binding
        }
    }
}


// Placeholder views for Faculty and Admin Login
struct FacultyLoginView: View {
    @State private var regno = ""
    @State private var password = ""
    @State private var showingDashboard = false
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            Text("Faculty Login")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.green)
            
            VStack(spacing: 20) {
                TextField("Faculty ID", text: $regno)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .font(.title3)
                
                SecureField("Password", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .font(.title3)
                
                Button(action: {
                    // Handle login validation here
                    if !regno.isEmpty && !password.isEmpty {
                        showingDashboard = true
                    }
                }) {
                    Text("Login")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.green)
                        .cornerRadius(10)
                }
            }
            .padding(.horizontal, 40)
            
            Spacer()
        }
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $showingDashboard) {
            FacultyDashboardView()
        }
    }
}

struct AdminLoginView: View {
    @State private var adminId = ""
    @State private var password = ""
    @State private var showingDashboard = false
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            Text("Admin Login")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.orange)
            
            VStack(spacing: 20) {
                TextField("Admin ID", text: $adminId)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .font(.title3)
                
                SecureField("Password", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .font(.title3)
                
                Button(action: {
                    // Handle login validation here
                    if !adminId.isEmpty && !password.isEmpty {
                        showingDashboard = true
                    }
                }) {
                    Text("Login")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.orange)
                        .cornerRadius(10)
                }
            }
            .padding(.horizontal, 40)
            
            Spacer()
        }
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $showingDashboard) {
            AdminDashboardView()
        }
    }
}
