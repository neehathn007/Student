//
//  FacultySidebarView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct FacultySidebarView: View {
    @Binding var currentPage: FacultyPage
    @Binding var showingSidebar: Bool
    let onLogout: () -> Void
    
    var body: some View {
        VStack {
            // Header
            VStack {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.green)
                    .padding(.top, 20)
                
                Text("Faculty Dashboard")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .padding(.bottom, 20)
            }
            .padding()
            .background(Color.green.opacity(0.1))
            
            // Navigation Items
            VStack(spacing: 0) {
                ForEach(FacultyPage.allCases, id: \.self) { page in
                    Button(action: {
                        currentPage = page
                        showingSidebar = false
                    }) {
                        HStack {
                            Image(systemName: page.icon)
                                .font(.title3)
                                .foregroundColor(currentPage == page ? .white : .green)
                                .frame(width: 25)
                            
                            Text(page.title)
                                .font(.body)
                                .foregroundColor(currentPage == page ? .white : .primary)
                            
                            Spacer()
                        }
                        .padding()
                        .background(currentPage == page ? Color.green : Color.clear)
                    }
                }
            }
            
            Spacer()
            
            // Logout Button
            Button(action: {
                showingSidebar = false
                onLogout()
            }) {
                HStack {
                    Image(systemName: "arrow.right.square")
                        .font(.title3)
                        .foregroundColor(.red)
                        .frame(width: 25)
                    
                    Text("Logout")
                        .font(.body)
                        .foregroundColor(.red)
                    
                    Spacer()
                }
                .padding()
            }
            .padding(.bottom, 30)
        }
        .frame(width: 250)
        .background(Color.white)
        .shadow(radius: 5)
    }
}