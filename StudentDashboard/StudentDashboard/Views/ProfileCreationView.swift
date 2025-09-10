//
//  ProfileCreationView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct ProfileCreationView: View {
    @State private var regno = ""
    @State private var studentName = ""
    @State private var email = ""
    @State private var phoneNumber = ""
    @State private var department = "Computer Science"
    @State private var year = "1st Year"
    @State private var cgpa = ""
    @State private var showingAlert = false
    @State private var alertMessage = ""
    @State private var createdProfiles: [StudentProfile] = []
    
    private let departments = [
        "Computer Science",
        "Information Technology", 
        "Electronics & Communication",
        "Mechanical Engineering",
        "Civil Engineering",
        "Business Administration"
    ]
    
    private let years = ["1st Year", "2nd Year", "3rd Year", "4th Year"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Header
                VStack(spacing: 15) {
                    Image(systemName: "person.text.rectangle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.orange)
                    
                    Text("Create Student Profile")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Create and manage student profiles for the system")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .background(Color.orange.opacity(0.05))
                .cornerRadius(15)
                .padding(.horizontal)
                
                // Profile Creation Form
                VStack(spacing: 20) {
                    // Registration Number
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Registration Number")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextField("Enter registration number", text: $regno)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Student Name
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Student Name")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextField("Enter full name", text: $studentName)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Email
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email Address")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextField("Enter email address", text: $email)
                            .keyboardType(.emailAddress)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Phone Number
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Phone Number")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextField("Enter phone number", text: $phoneNumber)
                            .keyboardType(.phonePad)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Department Selection
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Department")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        Menu {
                            ForEach(departments, id: \.self) { dept in
                                Button(dept) {
                                    department = dept
                                }
                            }
                        } label: {
                            HStack {
                                Text(department)
                                    .foregroundColor(.primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.orange)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                        }
                    }
                    
                    // Year Selection
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Academic Year")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        Menu {
                            ForEach(years, id: \.self) { yearOption in
                                Button(yearOption) {
                                    year = yearOption
                                }
                            }
                        } label: {
                            HStack {
                                Text(year)
                                    .foregroundColor(.primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.orange)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                        }
                    }
                    
                    // CGPA
                    VStack(alignment: .leading, spacing: 8) {
                        Text("CGPA")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextField("Enter CGPA (e.g., 8.5)", text: $cgpa)
                            .keyboardType(.decimalPad)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Create Profile Button
                    Button(action: {
                        createProfile()
                    }) {
                        HStack {
                            Image(systemName: "person.badge.plus")
                            Text("Create Profile")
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
                
                // Recent Created Profiles
                if !createdProfiles.isEmpty {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Recently Created Profiles")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                        
                        LazyVStack(spacing: 10) {
                            ForEach(createdProfiles.reversed(), id: \.id) { profile in
                                StudentProfileCard(profile: profile)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical)
        }
        .alert("Profile Creation", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func isFormValid() -> Bool {
        return !regno.isEmpty &&
               !studentName.isEmpty &&
               !email.isEmpty &&
               !phoneNumber.isEmpty &&
               !cgpa.isEmpty &&
               isValidEmail(email) &&
               isValidCGPA(cgpa)
    }
    
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    private func isValidCGPA(_ cgpa: String) -> Bool {
        guard let cgpaValue = Double(cgpa) else { return false }
        return cgpaValue >= 0.0 && cgpaValue <= 10.0
    }
    
    private func createProfile() {
        let newProfile = StudentProfile(
            regno: regno,
            name: studentName,
            email: email,
            phone: phoneNumber,
            department: department,
            year: year,
            cgpa: cgpa,
            createdAt: Date()
        )
        
        createdProfiles.append(newProfile)
        
        alertMessage = "Student profile created successfully!\n\nProfile for \(studentName) (Reg No: \(regno)) has been added to the system."
        showingAlert = true
        
        clearForm()
    }
    
    private func clearForm() {
        regno = ""
        studentName = ""
        email = ""
        phoneNumber = ""
        department = "Computer Science"
        year = "1st Year"
        cgpa = ""
    }
}

struct StudentProfileCard: View {
    let profile: StudentProfile
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(profile.name)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                Text(profile.department)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.orange)
                    .cornerRadius(8)
            }
            
            VStack(alignment: .leading, spacing: 5) {
                HStack {
                    Text("Reg No:")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Text(profile.regno)
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    Spacer()
                    
                    Text("CGPA:")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Text(profile.cgpa)
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
                
                HStack {
                    Text("Email:")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Text(profile.email)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .lineLimit(1)
                    
                    Spacer()
                }
                
                HStack {
                    Text("Year:")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Text(profile.year)
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    Spacer()
                    
                    Text("Created: \(formatDate(profile.createdAt))")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter.string(from: date)
    }
}

struct StudentProfile {
    let id = UUID()
    let regno: String
    let name: String
    let email: String
    let phone: String
    let department: String
    let year: String
    let cgpa: String
    let createdAt: Date
}