//
//  AboutView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // College Logo/Header
                VStack(spacing: 15) {
                    Image(systemName: "graduationcap.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)
                    
                    Text("ABC University")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                    
                    Text("Established 1985")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding()
                
                // Mission Section
                VStack(alignment: .leading, spacing: 15) {
                    Label("Our Mission", systemImage: "target")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                    
                    Text("To provide world-class education and foster innovation in technology and research. We are committed to developing skilled professionals who contribute to society and lead technological advancement.")
                        .font(.body)
                        .lineSpacing(4)
                        .padding()
                        .background(Color.blue.opacity(0.05))
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                
                // Vision Section
                VStack(alignment: .leading, spacing: 15) {
                    Label("Our Vision", systemImage: "eye")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.green)
                    
                    Text("To be a globally recognized institution that transforms lives through excellence in education, research, and innovation, creating leaders who shape the future of technology.")
                        .font(.body)
                        .lineSpacing(4)
                        .padding()
                        .background(Color.green.opacity(0.05))
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                
                // Values Section
                VStack(alignment: .leading, spacing: 15) {
                    Label("Our Values", systemImage: "heart")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.orange)
                    
                    LazyVStack(alignment: .leading, spacing: 8) {
                        ValueItem(value: "Excellence in Education")
                        ValueItem(value: "Innovation and Research")
                        ValueItem(value: "Integrity and Ethics")
                        ValueItem(value: "Diversity and Inclusion")
                        ValueItem(value: "Community Engagement")
                    }
                    .padding()
                    .background(Color.orange.opacity(0.05))
                    .cornerRadius(10)
                }
                .padding(.horizontal)
                
                // Contact Details Section
                VStack(alignment: .leading, spacing: 15) {
                    Label("Contact Information", systemImage: "envelope")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.purple)
                    
                    VStack(spacing: 12) {
                        ContactRow(icon: "location", title: "Address", value: "123 University Street, Education City, State 12345")
                        ContactRow(icon: "phone", title: "Phone", value: "+1 (555) 123-4567")
                        ContactRow(icon: "envelope", title: "Email", value: "info@abcuniversity.edu")
                        ContactRow(icon: "globe", title: "Website", value: "www.abcuniversity.edu")
                        ContactRow(icon: "clock", title: "Office Hours", value: "Monday - Friday: 8:00 AM - 5:00 PM")
                    }
                    .padding()
                    .background(Color.purple.opacity(0.05))
                    .cornerRadius(10)
                }
                .padding(.horizontal)
                
                // Departments Section
                VStack(alignment: .leading, spacing: 15) {
                    Label("Departments", systemImage: "building.2")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.indigo)
                    
                    LazyVStack(alignment: .leading, spacing: 8) {
                        DepartmentItem(name: "Computer Science & Engineering")
                        DepartmentItem(name: "Information Technology")
                        DepartmentItem(name: "Electronics & Communication")
                        DepartmentItem(name: "Mechanical Engineering")
                        DepartmentItem(name: "Civil Engineering")
                        DepartmentItem(name: "Business Administration")
                    }
                    .padding()
                    .background(Color.indigo.opacity(0.05))
                    .cornerRadius(10)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }
}

struct ValueItem: View {
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: "checkmark.circle.fill")
                .foregroundColor(.orange)
                .font(.body)
            
            Text(value)
                .font(.body)
        }
    }
}

struct ContactRow: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.purple)
                .font(.body)
                .frame(width: 20)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.gray)
                
                Text(value)
                    .font(.body)
                    .fontWeight(.medium)
            }
            
            Spacer()
        }
    }
}

struct DepartmentItem: View {
    let name: String
    
    var body: some View {
        HStack {
            Image(systemName: "graduationcap")
                .foregroundColor(.indigo)
                .font(.body)
            
            Text(name)
                .font(.body)
        }
    }
}