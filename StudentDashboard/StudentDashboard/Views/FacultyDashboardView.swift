//
//  FacultyDashboardView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct FacultyDashboardView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var showingSidebar = false
    @State private var currentPage: FacultyPage = .courseCreation
    @State private var showingLogoutAlert = false
    
    var body: some View {
        NavigationView {
            ZStack {
                // Main Content
                VStack {
                    // Top Navigation Bar
                    HStack {
                        Button(action: {
                            showingSidebar.toggle()
                        }) {
                            Image(systemName: "person.circle")
                                .font(.title2)
                                .foregroundColor(.green)
                        }
                        
                        Spacer()
                        
                        Text(currentPage.title)
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        Spacer()
                        
                        // Placeholder for symmetry
                        Image(systemName: "person.circle")
                            .font(.title2)
                            .opacity(0)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    
                    // Page Content
                    currentPageView
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                
                // Sidebar Overlay
                if showingSidebar {
                    Color.black.opacity(0.3)
                        .ignoresSafeArea()
                        .onTapGesture {
                            showingSidebar = false
                        }
                    
                    HStack {
                        FacultySidebarView(
                            currentPage: $currentPage,
                            showingSidebar: $showingSidebar,
                            onLogout: {
                                showingLogoutAlert = true
                            }
                        )
                        Spacer()
                    }
                    .transition(.move(edge: .leading))
                }
            }
        }
        .navigationBarHidden(true)
        .animation(.easeInOut, value: showingSidebar)
        .alert("Logout", isPresented: $showingLogoutAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Logout", role: .destructive) {
                presentationMode.wrappedValue.dismiss()
            }
        } message: {
            Text("Are you sure you want to logout?")
        }
    }
    
    @ViewBuilder
    private var currentPageView: some View {
        switch currentPage {
        case .courseCreation:
            CourseCreationView()
        case .courseApproval:
            CourseApprovalView()
        case .taskCreation:
            TaskCreationView()
        case .teacherNotify:
            TeacherNotifyView()
        }
    }
}

enum FacultyPage: CaseIterable {
    case courseCreation, courseApproval, taskCreation, teacherNotify
    
    var title: String {
        switch self {
        case .courseCreation: return "Course Creation"
        case .courseApproval: return "Course Approval"
        case .taskCreation: return "Task Creation"
        case .teacherNotify: return "Teacher Notify"
        }
    }
    
    var icon: String {
        switch self {
        case .courseCreation: return "plus.circle"
        case .courseApproval: return "checkmark.circle"
        case .taskCreation: return "doc.text"
        case .teacherNotify: return "bell"
        }
    }
}