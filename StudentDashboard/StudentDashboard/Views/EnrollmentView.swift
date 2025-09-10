//
//  EnrollmentView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct EnrollmentView: View {
    @State private var selectedSlot = "Select Slot"
    @State private var availableCourses: [Course] = []
    @State private var selectedCourse: Course?
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    private let slots = ["Slot A", "Slot B", "Slot C", "Slot D"]
    private let allCourses: [String: [Course]] = [
        "Slot A": [
            Course(code: "CSA01", name: "Data Structures", slot: "A"),
            Course(code: "CSA02", name: "Algorithms", slot: "A"),
            Course(code: "CSA03", name: "Computer Networks", slot: "A")
        ],
        "Slot B": [
            Course(code: "CSB01", name: "Database Management", slot: "B"),
            Course(code: "CSB02", name: "Software Engineering", slot: "B"),
            Course(code: "CSB03", name: "Operating Systems", slot: "B")
        ],
        "Slot C": [
            Course(code: "CSC01", name: "Web Development", slot: "C"),
            Course(code: "CSC02", name: "Mobile App Development", slot: "C"),
            Course(code: "CSC03", name: "Machine Learning", slot: "C")
        ],
        "Slot D": [
            Course(code: "CSD01", name: "Artificial Intelligence", slot: "D"),
            Course(code: "CSD02", name: "Cybersecurity", slot: "D"),
            Course(code: "CSD03", name: "Cloud Computing", slot: "D")
        ]
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header
                Text("Course Enrollment")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding()
                
                // Slot Selection
                VStack(alignment: .leading, spacing: 10) {
                    Text("Select Slot")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    Menu {
                        ForEach(slots, id: \.self) { slot in
                            Button(slot) {
                                selectedSlot = slot
                                availableCourses = allCourses[slot] ?? []
                                selectedCourse = nil
                            }
                        }
                    } label: {
                        HStack {
                            Text(selectedSlot)
                                .foregroundColor(selectedSlot == "Select Slot" ? .gray : .primary)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.blue)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    .padding(.horizontal)
                }
                
                // Available Courses
                if !availableCourses.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Available Courses")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        LazyVStack(spacing: 10) {
                            ForEach(availableCourses, id: \.code) { course in
                                CourseSelectionCard(
                                    course: course,
                                    isSelected: selectedCourse?.code == course.code
                                ) {
                                    selectedCourse = course
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                // Enroll Button
                if selectedCourse != nil {
                    Button(action: {
                        enrollInCourse()
                    }) {
                        Text("Enroll in \(selectedCourse!.code)")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(Color.green)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
        .alert("Enrollment Status", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func enrollInCourse() {
        guard let course = selectedCourse else { return }
        
        alertMessage = "Your enrollment request for \(course.code) - \(course.name) has been submitted for approval."
        showingAlert = true
        
        // Reset selection after enrollment
        selectedCourse = nil
    }
}

struct CourseSelectionCard: View {
    let course: Course
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    Text(course.code)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                    
                    Text(course.name)
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                        .font(.title2)
                } else {
                    Image(systemName: "circle")
                        .foregroundColor(.gray)
                        .font(.title2)
                }
            }
            .padding()
            .background(isSelected ? Color.green.opacity(0.1) : Color.white)
            .cornerRadius(10)
            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.green : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}