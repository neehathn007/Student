//
//  AdminNotificationsView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct AdminNotificationsPanelView: View {
    @State private var notificationTitle = ""
    @State private var notificationMessage = ""
    @State private var targetAudience = "All Students"
    @State private var priority = "Medium"
    @State private var showingAlert = false
    @State private var alertMessage = ""
    @State private var sentNotifications: [AdminNotification] = []
    
    private let audiences = ["All Students", "All Faculty", "All Users"]
    private let priorities = ["Low", "Medium", "High"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Header
                VStack(spacing: 15) {
                    Image(systemName: "bell.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.orange)
                    
                    Text("Send Notification")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Send notifications and messages to students and faculty")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .background(Color.orange.opacity(0.05))
                .cornerRadius(15)
                .padding(.horizontal)
                
                // Notification Form
                VStack(spacing: 20) {
                    // Target Audience Selection
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Target Audience")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        Menu {
                            ForEach(audiences, id: \.self) { audience in
                                Button(audience) {
                                    targetAudience = audience
                                }
                            }
                        } label: {
                            HStack {
                                Text(targetAudience)
                                    .foregroundColor(.primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.orange)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                        }
                    }
                    
                    // Notification Title
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Notification Title")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextField("Enter notification title", text: $notificationTitle)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Notification Message
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Notification Message")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextEditor(text: $notificationMessage)
                            .frame(minHeight: 120)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Priority Selection
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Priority Level")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        Menu {
                            ForEach(priorities, id: \.self) { priorityOption in
                                Button(priorityOption) {
                                    priority = priorityOption
                                }
                            }
                        } label: {
                            HStack {
                                Text(priority)
                                    .foregroundColor(.primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.orange)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                        }
                    }
                    
                    // Send Notification Button
                    Button(action: {
                        sendNotification()
                    }) {
                        HStack {
                            Image(systemName: "paperplane.fill")
                            Text("Send Notification")
                        }
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(isFormValid() ? Color.orange : Color.gray)
                        .cornerRadius(10)
                    }
                    .disabled(!isFormValid())
                    
                    // Clear Form Button
                    Button(action: {
                        clearForm()
                    }) {
                        Text("Clear Form")
                            .font(.body)
                            .fontWeight(.medium)
                            .foregroundColor(.orange)
                            .frame(maxWidth: .infinity)
                            .frame(height: 45)
                            .background(Color.orange.opacity(0.1))
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal)
                
                // Recent Notifications Section
                if !sentNotifications.isEmpty {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Recent Notifications")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                        
                        LazyVStack(spacing: 10) {
                            ForEach(sentNotifications.reversed(), id: \.id) { notification in
                                RecentNotificationCard(notification: notification)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical)
        }
        .alert("Notification Sent", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func isFormValid() -> Bool {
        return !notificationTitle.isEmpty && !notificationMessage.isEmpty
    }
    
    private func sendNotification() {
        let newNotification = AdminNotification(
            title: notificationTitle,
            message: notificationMessage,
            audience: targetAudience,
            priority: priority,
            timestamp: Date()
        )
        
        sentNotifications.append(newNotification)
        
        alertMessage = "Notification '\(notificationTitle)' has been sent to \(targetAudience.lowercased()) successfully!"
        showingAlert = true
        
        clearForm()
    }
    
    private func clearForm() {
        notificationTitle = ""
        notificationMessage = ""
        targetAudience = "All Students"
        priority = "Medium"
    }
}

struct RecentNotificationCard: View {
    let notification: AdminNotification
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(notification.title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .lineLimit(1)
                
                Spacer()
                
                Text(notification.priority)
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(priorityColor(notification.priority))
                    .cornerRadius(8)
            }
            
            Text(notification.message)
                .font(.body)
                .foregroundColor(.primary)
                .lineLimit(3)
                .lineSpacing(2)
            
            HStack {
                HStack {
                    Image(systemName: "person.2")
                        .font(.caption)
                        .foregroundColor(.orange)
                    
                    Text(notification.audience)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.orange)
                }
                
                Spacer()
                
                Text(formatDate(notification.timestamp))
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
    }
    
    private func priorityColor(_ priority: String) -> Color {
        switch priority {
        case "High": return .red
        case "Medium": return .orange
        case "Low": return .green
        default: return .gray
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

struct AdminNotification {
    let id = UUID()
    let title: String
    let message: String
    let audience: String
    let priority: String
    let timestamp: Date
}
