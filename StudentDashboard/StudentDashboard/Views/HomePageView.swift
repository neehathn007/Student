//
//  HomePageView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct HomePageView: View {
    @State private var registeredCourses = [
        Course(code: "CSA01", name: "Data Structures", slot: "A"),
        Course(code: "CSB02", name: "Database Management", slot: "B"),
        Course(code: "CSC03", name: "Web Development", slot: "C")
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // College Banner
                VStack {
                    Image(systemName: "graduationcap.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)
                    
                    Text("ABC University")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                    
                    Text("Excellence in Education")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(
                    LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.blue.opacity(0.05)]), startPoint: .top, endPoint: .bottom)
                )
                .cornerRadius(15)
                .padding(.horizontal)
                
                // Courses Section
                VStack(alignment: .leading, spacing: 15) {
                    HStack {
                        Text("Registered Courses")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Spacer()
                    }
                    .padding(.horizontal)
                    
                    if registeredCourses.isEmpty {
                        Text("No courses registered yet")
                            .foregroundColor(.gray)
                            .padding()
                    } else {
                        LazyVStack(spacing: 10) {
                            ForEach(registeredCourses, id: \.code) { course in
                                CourseCard(course: course)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical)
        }
    }
}

struct CourseCard: View {
    let course: Course
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(course.code)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.blue)
                
                Text(course.name)
                    .font(.body)
                    .foregroundColor(.primary)
                
                Text("Slot: \(course.slot)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.blue)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.3), radius: 5, x: 0, y: 2)
    }
}

struct Course {
    let code: String
    let name: String
    let slot: String
}