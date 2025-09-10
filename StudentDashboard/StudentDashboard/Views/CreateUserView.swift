//
//  CreateUserView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct CreateUserView: View {
    @State private var userType = "Student"
    @State private var registerNo = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var showingAlert = false
    @State private var alertMessage = ""
    @State private var createdUsers: [CreatedUser] = []
    
    private let userTypes = ["Student", "Faculty"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Header
                VStack(spacing: 15) {
                    Image(systemName: "person.badge.plus.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.orange)
                    
                    Text("Create New User")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Create login credentials for students and faculty")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .background(Color.orange.opacity(0.05))
                .cornerRadius(15)
                .padding(.horizontal)
                
                // User Creation Form
                VStack(spacing: 20) {
                    // User Type Selection
                    VStack(alignment: .leading, spacing: 8) {
                        Text("User Type")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        Picker("User Type", selection: $userType) {
                            ForEach(userTypes, id: \.self) { type in
                                Text(type).tag(type)
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Register Number
                    VStack(alignment: .leading, spacing: 8) {
                        Text(userType == "Student" ? "Registration Number" : "Faculty ID")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextField("Enter \(userType == "Student" ? "registration number" : "faculty ID")", text: $registerNo)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Password
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Password")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        SecureField("Enter password", text: $password)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Confirm Password
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Confirm Password")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        SecureField("Confirm password", text: $confirmPassword)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(passwordMatchColor(), lineWidth: 1)
                            )
                    }
                    
                    // Password Match Indicator
                    if !confirmPassword.isEmpty {
                        HStack {
                            Image(systemName: passwordsMatch() ? "checkmark.circle.fill" : "xmark.circle.fill")
                                .foregroundColor(passwordsMatch() ? .green : .red)
                            
                            Text(passwordsMatch() ? "Passwords match" : "Passwords do not match")
                                .font(.caption)
                                .foregroundColor(passwordsMatch() ? .green : .red)
                            
                            Spacer()
                        }
                        .padding(.horizontal)
                    }
                    
                    // Create User Button
                    Button(action: {
                        createUser()
                    }) {
                        HStack {
                            Image(systemName: "person.badge.plus")
                            Text("Create \(userType)")
                        }
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(isFormValid() ? Color.orange : Color.gray)
                        .cornerRadius(10)
                    }
                    .disabled(!isFormValid())
                    
                    // Clear Form Button
                    Button(action: {
                        clearForm()
                    }) {
                        Text("Clear Form")
                            .font(.body)
                            .fontWeight(.medium)
                            .foregroundColor(.orange)
                            .frame(maxWidth: .infinity)
                            .frame(height: 45)
                            .background(Color.orange.opacity(0.1))
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal)
                
                // Recent Created Users
                if !createdUsers.isEmpty {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Recently Created Users")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                        
                        LazyVStack(spacing: 10) {
                            ForEach(createdUsers.reversed(), id: \.id) { user in
                                CreatedUserCard(user: user)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical)
        }
        .alert("User Creation", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func isFormValid() -> Bool {
        return !registerNo.isEmpty &&
               !password.isEmpty &&
               !confirmPassword.isEmpty &&
               passwordsMatch() &&
               password.count >= 6
    }
    
    private func passwordsMatch() -> Bool {
        return password == confirmPassword
    }
    
    private func passwordMatchColor() -> Color {
        if confirmPassword.isEmpty {
            return Color.clear
        }
        return passwordsMatch() ? Color.green : Color.red
    }
    
    private func createUser() {
        let newUser = CreatedUser(
            type: userType,
            registerNo: registerNo,
            createdAt: Date()
        )
        
        createdUsers.append(newUser)
        
        alertMessage = "\(userType) account created successfully!\n\nCredentials:\n\(userType == "Student" ? "Registration No" : "Faculty ID"): \(registerNo)\nPassword: \(password)\n\nUser can now login to the system."
        showingAlert = true
        
        clearForm()
    }
    
    private func clearForm() {
        registerNo = ""
        password = ""
        confirmPassword = ""
    }
}

struct CreatedUserCard: View {
    let user: CreatedUser
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                HStack {
                    Text(user.type)
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(user.type == "Student" ? Color.blue : Color.green)
                        .cornerRadius(8)
                    
                    Spacer()
                }
                
                Text(user.type == "Student" ? "Reg No: \(user.registerNo)" : "Faculty ID: \(user.registerNo)")
                    .font(.body)
                    .fontWeight(.medium)
                
                Text("Created: \(formatDate(user.createdAt))")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Image(systemName: "checkmark.circle.fill")
                .font(.title2)
                .foregroundColor(.green)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

struct CreatedUser {
    let id = UUID()
    let type: String
    let registerNo: String
    let createdAt: Date
}