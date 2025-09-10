//
//  CourseApprovalView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct CourseApprovalView: View {
    @State private var enrollmentRequests = [
        EnrollmentRequest(studentName: "John Doe", regno: "2021001", courseCode: "CSA01", courseName: "Data Structures", slot: "A", requestDate: "Dec 8, 2024", status: .pending),
        EnrollmentRequest(studentName: "Jane Smith", regno: "2021002", courseCode: "CSA01", courseName: "Data Structures", slot: "A", requestDate: "Dec 7, 2024", status: .pending),
        EnrollmentRequest(studentName: "Mike Johnson", regno: "2021003", courseCode: "CSB02", courseName: "Database Management", slot: "B", requestDate: "Dec 6, 2024", status: .pending),
        EnrollmentRequest(studentName: "Sarah Wilson", regno: "2021004", courseCode: "CSC03", courseName: "Web Development", slot: "C", requestDate: "Dec 5, 2024", status: .approved),
        EnrollmentRequest(studentName: "David Brown", regno: "2021005", courseCode: "CSA01", courseName: "Data Structures", slot: "A", requestDate: "Dec 4, 2024", status: .rejected)
    ]
    
    @State private var selectedFilter: RequestStatus = .all
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    var filteredRequests: [EnrollmentRequest] {
        if selectedFilter == .all {
            return enrollmentRequests
        }
        return enrollmentRequests.filter { $0.status == selectedFilter }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: 15) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 50))
                    .foregroundColor(.green)
                
                Text("Course Enrollment Requests")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Review and approve student enrollment requests")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .background(Color.green.opacity(0.05))
            
            // Filter Buttons
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach([RequestStatus.all, .pending, .approved, .rejected], id: \.self) { status in
                        Button(action: {
                            selectedFilter = status
                        }) {
                            Text(status.displayName)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(selectedFilter == status ? .white : .green)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(selectedFilter == status ? Color.green : Color.green.opacity(0.1))
                                .cornerRadius(20)
                        }
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical, 10)
            
            // Requests List
            ScrollView {
                LazyVStack(spacing: 12) {
                    if filteredRequests.isEmpty {
                        VStack(spacing: 20) {
                            Image(systemName: "tray")
                                .font(.system(size: 50))
                                .foregroundColor(.gray)
                            
                            Text("No \(selectedFilter.displayName.lowercased()) requests")
                                .font(.title3)
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 50)
                    } else {
                        ForEach(filteredRequests.indices, id: \.self) { index in
                            EnrollmentRequestCard(
                                request: $enrollmentRequests[enrollmentRequests.firstIndex { $0.id == filteredRequests[index].id }!],
                                onApprove: {
                                    approveRequest(at: index)
                                },
                                onReject: {
                                    rejectRequest(at: index)
                                }
                            )
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
        .alert("Request Status", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func approveRequest(at index: Int) {
        let request = filteredRequests[index]
        if let mainIndex = enrollmentRequests.firstIndex(where: { $0.id == request.id }) {
            enrollmentRequests[mainIndex].status = .approved
            alertMessage = "Enrollment request for \(request.studentName) has been approved."
            showingAlert = true
        }
    }
    
    private func rejectRequest(at index: Int) {
        let request = filteredRequests[index]
        if let mainIndex = enrollmentRequests.firstIndex(where: { $0.id == request.id }) {
            enrollmentRequests[mainIndex].status = .rejected
            alertMessage = "Enrollment request for \(request.studentName) has been rejected."
            showingAlert = true
        }
    }
}

struct EnrollmentRequestCard: View {
    @Binding var request: EnrollmentRequest
    let onApprove: () -> Void
    let onReject: () -> Void
    
    var body: some View {
        VStack(spacing: 15) {
            // Student Info
            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    Text(request.studentName)
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Text("Reg No: \(request.regno)")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                StatusBadge(status: request.status)
            }
            
            // Course Info
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Course:")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.gray)
                    
                    Spacer()
                    
                    Text("\(request.courseCode) - \(request.courseName)")
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
                
                HStack {
                    Text("Slot:")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.gray)
                    
                    Spacer()
                    
                    Text("Slot \(request.slot)")
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
                
                HStack {
                    Text("Request Date:")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.gray)
                    
                    Spacer()
                    
                    Text(request.requestDate)
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
            }
            
            // Action Buttons
            if request.status == .pending {
                HStack(spacing: 15) {
                    Button(action: onReject) {
                        HStack {
                            Image(systemName: "xmark")
                            Text("Reject")
                        }
                        .font(.body)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(Color.red)
                        .cornerRadius(8)
                    }
                    
                    Button(action: onApprove) {
                        HStack {
                            Image(systemName: "checkmark")
                            Text("Approve")
                        }
                        .font(.body)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(Color.green)
                        .cornerRadius(8)
                    }
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.3), radius: 4, x: 0, y: 2)
    }
}

struct StatusBadge: View {
    let status: RequestStatus
    
    var body: some View {
        Text(status.displayName)
            .font(.caption)
            .fontWeight(.bold)
            .foregroundColor(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(status.color)
            .cornerRadius(12)
    }
}

struct EnrollmentRequest {
    let id = UUID()
    let studentName: String
    let regno: String
    let courseCode: String
    let courseName: String
    let slot: String
    let requestDate: String
    var status: RequestStatus
}

enum RequestStatus: CaseIterable {
    case all, pending, approved, rejected
    
    var displayName: String {
        switch self {
        case .all: return "All"
        case .pending: return "Pending"
        case .approved: return "Approved"
        case .rejected: return "Rejected"
        }
    }
    
    var color: Color {
        switch self {
        case .all: return .blue
        case .pending: return .orange
        case .approved: return .green
        case .rejected: return .red
        }
    }
}