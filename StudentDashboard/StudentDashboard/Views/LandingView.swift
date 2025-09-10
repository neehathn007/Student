
import SwiftUI

struct LandingView: View {
    var body: some View {
        NavigationView {
            VStack(spacing: 40) {
                Spacer()
                
                // College Name
                Text("ABC University")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
                    .padding(.top, 50)
                
                Spacer()
                
                // Login Buttons
                VStack(spacing: 20) {
                    NavigationLink(destination: StudentLoginView()) {
                        LoginButton(title: "Student", color: .blue)
                    }
                    
                    NavigationLink(destination: FacultyLoginView()) {
                        LoginButton(title: "Faculty", color: .green)
                    }
                    
                    NavigationLink(destination: AdminLoginView()) {
                        LoginButton(title: "Admin", color: .orange)
                    }
                }
                .padding(.horizontal, 40)
                
                Spacer()
            }
            .background(
                LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.white]), startPoint: .top, endPoint: .bottom)
            )
        }
        .navigationBarHidden(true)
    }
}

struct LoginButton: View {
    let title: String
    let color: Color
    
    var body: some View {
        Text(title)
            .font(.title2)
            .fontWeight(.semibold)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 55)
            .background(color)
            .cornerRadius(15)
            .shadow(radius: 5)
    }
}
