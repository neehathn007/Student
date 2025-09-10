//
//  SurveyReportView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct SurveyReportView: View {
    @State private var selectedSlot = "All Slots"
    @State private var surveyData: [SurveyData] = generateSampleSurveyData()
    
    private let slots = ["All Slots", "Slot A", "Slot B", "Slot C", "Slot D"]
    
    var filteredSurveyData: [SurveyData] {
        if selectedSlot == "All Slots" {
            return surveyData
        }
        return surveyData.filter { $0.slot == selectedSlot }
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Header
                VStack(spacing: 15) {
                    Image(systemName: "chart.bar.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.orange)
                    
                    Text("Survey Report")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("View student course preferences for next semester")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .background(Color.orange.opacity(0.05))
                .cornerRadius(15)
                .padding(.horizontal)
                
                // Filter Section
                VStack(alignment: .leading, spacing: 10) {
                    Text("Filter by Slot")
                        .font(.headline)
                        .fontWeight(.medium)
                        .padding(.horizontal)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(slots, id: \.self) { slot in
                                Button(action: {
                                    selectedSlot = slot
                                }) {
                                    Text(slot)
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                        .foregroundColor(selectedSlot == slot ? .white : .orange)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 8)
                                        .background(selectedSlot == slot ? Color.orange : Color.orange.opacity(0.1))
                                        .cornerRadius(20)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                // Summary Statistics
                VStack(spacing: 15) {
                    Text("Survey Summary")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .padding(.horizontal)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 15) {
                        StatCard(
                            title: "Total Responses",
                            value: "\(getTotalResponses())",
                            icon: "person.2",
                            color: .blue
                        )
                        
                        StatCard(
                            title: "Popular Slot",
                            value: getMostPopularSlot(),
                            icon: "star",
                            color: .green
                        )
                        
                        StatCard(
                            title: "Total Courses",
                            value: "\(getUniqueCourses())",
                            icon: "book",
                            color: .purple
                        )
                        
                        StatCard(
                            title: "Avg per Course",
                            value: String(format: "%.1f", getAverageStudentsPerCourse()),
                            icon: "chart.line.uptrend.xyaxis",
                            color: .orange
                        )
                    }
                    .padding(.horizontal)
                }
                
                // Course Demand Report
                VStack(alignment: .leading, spacing: 15) {
                    Text("Course Demand Analysis")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .padding(.horizontal)
                    
                    LazyVStack(spacing: 12) {
                        ForEach(filteredSurveyData.sorted(by: { $0.studentCount > $1.studentCount }), id: \.id) { courseData in
                            CourseDataCard(data: courseData)
                        }
                    }
                    .padding(.horizontal)
                }
                
                // Slot-wise Distribution
                if selectedSlot == "All Slots" {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Slot-wise Distribution")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                        
                        LazyVStack(spacing: 10) {
                            ForEach(getSlotDistribution(), id: \.slot) { slotData in
                                SlotDistributionCard(data: slotData)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                // Export Report Button
                Button(action: {
                    // Handle report export
                }) {
                    HStack {
                        Image(systemName: "square.and.arrow.up")
                        Text("Export Report")
                    }
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(Color.orange)
                    .cornerRadius(10)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }
    
    private func getTotalResponses() -> Int {
        return filteredSurveyData.reduce(0) { $0 + $1.studentCount }
    }
    
    private func getMostPopularSlot() -> String {
        let slotCounts = Dictionary(grouping: surveyData, by: { $0.slot })
            .mapValues { courses in courses.reduce(0) { $0 + $1.studentCount } }
        return slotCounts.max(by: { $0.value < $1.value })?.key ?? "N/A"
    }
    
    private func getUniqueCourses() -> Int {
        return Set(filteredSurveyData.map { $0.courseCode }).count
    }
    
    private func getAverageStudentsPerCourse() -> Double {
        guard !filteredSurveyData.isEmpty else { return 0.0 }
        let totalStudents = getTotalResponses()
        return Double(totalStudents) / Double(getUniqueCourses())
    }
    
    private func getSlotDistribution() -> [SlotDistribution] {
        let slotGroups = Dictionary(grouping: surveyData, by: { $0.slot })
        return slotGroups.map { (slot, courses) in
            SlotDistribution(
                slot: slot,
                totalStudents: courses.reduce(0) { $0 + $1.studentCount },
                courseCount: courses.count
            )
        }.sorted(by: { $0.totalStudents > $1.totalStudents })
    }
}

struct CourseDataCard: View {
    let data: SurveyData
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(data.courseCode)
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.orange)
                    
                    Spacer()
                    
                    Text("Slot \(data.slot)")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                
                Text(data.courseName)
                    .font(.body)
                    .fontWeight(.medium)
                    .lineLimit(2)
                
                HStack {
                    Image(systemName: "person.2.fill")
                        .foregroundColor(.gray)
                    
                    Text("\(data.studentCount) students interested")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    
                    Spacer()
                }
            }
            
            VStack {
                Text("\(data.studentCount)")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.orange)
                
                Text("Students")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .frame(width: 80)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(color)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
    }
}

struct SlotDistributionCard: View {
    let data: SlotDistribution
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(data.slot)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Text("\(data.courseCount) courses available")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 5) {
                Text("\(data.totalStudents)")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.orange)
                
                Text("interested")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: .gray.opacity(0.2), radius: 2, x: 0, y: 1)
    }
}

struct SurveyData {
    let id = UUID()
    let courseCode: String
    let courseName: String
    let slot: String
    let studentCount: Int
}

struct SlotDistribution {
    let slot: String
    let totalStudents: Int
    let courseCount: Int
}

private func generateSampleSurveyData() -> [SurveyData] {
    return [
        SurveyData(courseCode: "CSA01", courseName: "Data Structures", slot: "Slot A", studentCount: 45),
        SurveyData(courseCode: "CSA02", courseName: "Algorithms", slot: "Slot A", studentCount: 38),
        SurveyData(courseCode: "CSA03", courseName: "Computer Networks", slot: "Slot A", studentCount: 32),
        SurveyData(courseCode: "CSB01", courseName: "Database Management", slot: "Slot B", studentCount: 42),
        SurveyData(courseCode: "CSB02", courseName: "Software Engineering", slot: "Slot B", studentCount: 36),
        SurveyData(courseCode: "CSB03", courseName: "Operating Systems", slot: "Slot B", studentCount: 29),
        SurveyData(courseCode: "CSC01", courseName: "Web Development", slot: "Slot C", studentCount: 51),
        SurveyData(courseCode: "CSC02", courseName: "Mobile App Development", slot: "Slot C", studentCount: 47),
        SurveyData(courseCode: "CSC03", courseName: "Machine Learning", slot: "Slot C", studentCount: 54),
        SurveyData(courseCode: "CSD01", courseName: "Artificial Intelligence", slot: "Slot D", studentCount: 49),
        SurveyData(courseCode: "CSD02", courseName: "Cybersecurity", slot: "Slot D", studentCount: 43),
        SurveyData(courseCode: "CSD03", courseName: "Cloud Computing", slot: "Slot D", studentCount: 40)
    ]
}