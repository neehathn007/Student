//
//  CourseCreationView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct CourseCreationView: View {
    @State private var selectedSlot = "Select Slot"
    @State private var selectedCourseCode = "Select Course Code"
    @State private var courseName = ""
    @State private var numberOfSeats = ""
    @State private var selectedDate = Date()
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    private let slots = ["Slot A", "Slot B", "Slot C", "Slot D"]
    private let courseCodes = ["CSA01", "CSA02", "CSA03", "CSB01", "CSB02", "CSB03", "CSC01", "CSC02", "CSC03", "CSD01", "CSD02", "CSD03"]
    private let courseNames: [String: String] = [
        "CSA01": "Data Structures",
        "CSA02": "Algorithms",
        "CSA03": "Computer Networks",
        "CSB01": "Database Management",
        "CSB02": "Software Engineering",
        "CSB03": "Operating Systems",
        "CSC01": "Web Development",
        "CSC02": "Mobile App Development",
        "CSC03": "Machine Learning",
        "CSD01": "Artificial Intelligence",
        "CSD02": "Cybersecurity",
        "CSD03": "Cloud Computing"
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Header
                VStack(spacing: 10) {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.green)
                    
                    Text("Create New Course")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Fill in the details to create a new course")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                
                // Form Fields
                VStack(spacing: 20) {
                    // Slot Selection
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Select Slot")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        Menu {
                            ForEach(slots, id: \.self) { slot in
                                Button(slot) {
                                    selectedSlot = slot
                                }
                            }
                        } label: {
                            HStack {
                                Text(selectedSlot)
                                    .foregroundColor(selectedSlot == "Select Slot" ? .gray : .primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.green)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                        }
                    }
                    
                    // Course Code Selection
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Course Code")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        Menu {
                            ForEach(courseCodes, id: \.self) { code in
                                Button(code) {
                                    selectedCourseCode = code
                                    courseName = courseNames[code] ?? ""
                                }
                            }
                        } label: {
                            HStack {
                                Text(selectedCourseCode)
                                    .foregroundColor(selectedCourseCode == "Select Course Code" ? .gray : .primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.green)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                        }
                    }
                    
                    // Course Name Display
                    if !courseName.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Course Name")
                                .font(.headline)
                                .fontWeight(.medium)
                            
                            Text(courseName)
                                .font(.body)
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.green.opacity(0.1))
                                .cornerRadius(10)
                        }
                    }
                    
                    // Number of Seats
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Number of Seats")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextField("Enter number of seats", text: $numberOfSeats)
                            .keyboardType(.numberPad)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Date Selection
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Date of Creation")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        DatePicker("Select Date and Time", selection: $selectedDate, displayedComponents: [.date, .hourAndMinute])
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                }
                .padding(.horizontal)
                
                // Create Course Button
                Button(action: {
                    createCourse()
                }) {
                    Text("Create Course")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(isFormValid() ? Color.green : Color.gray)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                .disabled(!isFormValid())
                
                // Reset Button
                Button(action: {
                    resetForm()
                }) {
                    Text("Reset Form")
                        .font(.body)
                        .fontWeight(.medium)
                        .foregroundColor(.green)
                        .frame(maxWidth: .infinity)
                        .frame(height: 45)
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(10)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .alert("Course Creation", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func isFormValid() -> Bool {
        return selectedSlot != "Select Slot" &&
               selectedCourseCode != "Select Course Code" &&
               !numberOfSeats.isEmpty &&
               Int(numberOfSeats) != nil
    }
    
    private func createCourse() {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        
        alertMessage = "Course '\(courseName)' has been created successfully!\n\nDetails:\nSlot: \(selectedSlot)\nCode: \(selectedCourseCode)\nSeats: \(numberOfSeats)\nDate: \(formatter.string(from: selectedDate))"
        showingAlert = true
        
        // Reset form after creation
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            resetForm()
        }
    }
    
    private func resetForm() {
        selectedSlot = "Select Slot"
        selectedCourseCode = "Select Course Code"
        courseName = ""
        numberOfSeats = ""
        selectedDate = Date()
    }
}