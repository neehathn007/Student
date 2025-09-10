//
//  SurveyView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct SurveyView: View {
    @State private var surveyEntries: [SurveyEntry] = [SurveyEntry()]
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
            VStack(spacing: 20) {
                // Header
                VStack(spacing: 10) {
                    Text("Next Semester Survey")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Select your preferred courses for each slot")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                
                // Survey Entries
                LazyVStack(spacing: 20) {
                    ForEach(surveyEntries.indices, id: \.self) { index in
                        SurveyEntryCard(
                            entry: $surveyEntries[index],
                            entryNumber: index + 1,
                            slots: slots,
                            courseCodes: courseCodes,
                            courseNames: courseNames,
                            onDelete: {
                                if surveyEntries.count > 1 {
                                    surveyEntries.remove(at: index)
                                }
                            }
                        )
                    }
                }
                .padding(.horizontal)
                
                // Add Entry Button
                Button(action: {
                    surveyEntries.append(SurveyEntry())
                }) {
                    HStack {
                        Image(systemName: "plus.circle")
                        Text("Add Another Entry")
                    }
                    .font(.body)
                    .fontWeight(.semibold)
                    .foregroundColor(.blue)
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding(.horizontal)
                
                // Submit Button
                Button(action: {
                    submitSurvey()
                }) {
                    Text("Submit Survey")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.green)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                .disabled(!isValidSurvey())
                .opacity(isValidSurvey() ? 1.0 : 0.6)
            }
            .padding(.vertical)
        }
        .alert("Survey Status", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func isValidSurvey() -> Bool {
        return surveyEntries.allSatisfy { entry in
            !entry.selectedSlot.isEmpty && entry.selectedSlot != "Select Slot" &&
            !entry.selectedCourseCode.isEmpty && entry.selectedCourseCode != "Select Course Code"
        }
    }
    
    private func submitSurvey() {
        alertMessage = "Your course preferences for next semester have been submitted successfully!"
        showingAlert = true
    }
}

struct SurveyEntryCard: View {
    @Binding var entry: SurveyEntry
    let entryNumber: Int
    let slots: [String]
    let courseCodes: [String]
    let courseNames: [String: String]
    let onDelete: () -> Void
    
    var body: some View {
        VStack(spacing: 15) {
            // Header
            HStack {
                Text("Preference \(entryNumber)")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                if entryNumber > 1 {
                    Button(action: onDelete) {
                        Image(systemName: "trash")
                            .foregroundColor(.red)
                    }
                }
            }
            
            // Slot Selection
            VStack(alignment: .leading, spacing: 8) {
                Text("Slot")
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Menu {
                    ForEach(slots, id: \.self) { slot in
                        Button(slot) {
                            entry.selectedSlot = slot
                        }
                    }
                } label: {
                    HStack {
                        Text(entry.selectedSlot.isEmpty ? "Select Slot" : entry.selectedSlot)
                            .foregroundColor(entry.selectedSlot.isEmpty ? .gray : .primary)
                        Spacer()
                        Image(systemName: "chevron.down")
                            .foregroundColor(.blue)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                }
            }
            
            // Course Code Selection
            VStack(alignment: .leading, spacing: 8) {
                Text("Course Code")
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Menu {
                    ForEach(courseCodes, id: \.self) { code in
                        Button(code) {
                            entry.selectedCourseCode = code
                            entry.courseName = courseNames[code] ?? ""
                        }
                    }
                } label: {
                    HStack {
                        Text(entry.selectedCourseCode.isEmpty ? "Select Course Code" : entry.selectedCourseCode)
                            .foregroundColor(entry.selectedCourseCode.isEmpty ? .gray : .primary)
                        Spacer()
                        Image(systemName: "chevron.down")
                            .foregroundColor(.blue)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                }
            }
            
            // Course Name Display
            if !entry.courseName.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Course Name")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    Text(entry.courseName)
                        .font(.body)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(8)
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 2)
    }
}

struct SurveyEntry {
    var selectedSlot = ""
    var selectedCourseCode = ""
    var courseName = ""
}