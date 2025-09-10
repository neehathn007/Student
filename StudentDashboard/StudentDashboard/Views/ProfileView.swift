//
//  ProfileView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct ProfileView: View {
    @State private var studentDetails = StudentDetails(
        regno: "2021001",
        name: "John Doe",
        email: "john.doe@university.edu",
        phone: "+1 234 567 8900",
        department: "Computer Science",
        year: "3rd Year",
        cgpa: "8.5"
    )
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Profile Header
                VStack(spacing: 15) {
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 100))
                        .foregroundColor(.blue)
                    
                    Text(studentDetails.name)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Reg No: \(studentDetails.regno)")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding()
                
                // Student Details
                VStack(spacing: 15) {
                    ProfileDetailRow(title: "Email", value: studentDetails.email, icon: "envelope")
                    ProfileDetailRow(title: "Phone", value: studentDetails.phone, icon: "phone")
                    ProfileDetailRow(title: "Department", value: studentDetails.department, icon: "building.2")
                    ProfileDetailRow(title: "Year", value: studentDetails.year, icon: "calendar")
                    ProfileDetailRow(title: "CGPA", value: studentDetails.cgpa, icon: "star")
                }
                .padding(.horizontal)
                
                // Edit Profile Button
                Button(action: {
                    // Handle edit profile
                }) {
                    Text("Edit Profile")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                .padding(.top, 20)
            }
            .padding(.vertical)
        }
    }
}

struct ProfileDetailRow: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.blue)
                .frame(width: 25)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.gray)
                
                Text(value)
                    .font(.body)
                    .fontWeight(.medium)
            }
            
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
    }
}

struct StudentDetails {
    let regno: String
    let name: String
    let email: String
    let phone: String
    let department: String
    let year: String
    let cgpa: String
}