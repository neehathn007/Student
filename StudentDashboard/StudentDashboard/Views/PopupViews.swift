//
//  PopupViews.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//

import SwiftUI

// MARK: - Models

struct TaskItem: Identifiable {
    let id = UUID()
    let title: String
    let course: String
    let dueDate: String
    let status: String
    let priority: String
}

struct NotificationItem: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let date: String
    var isRead: Bool
}

struct MessageItem: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let sender: String
    let date: String
    var isRead: Bool
}

// MARK: - Task Page View

struct TaskPageView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var tasks: [TaskItem] = [
        TaskItem(title: "Assignment 1 - Data Structures", course: "CSA01", dueDate: "Dec 15, 2024", status: "Pending", priority: "High"),
        TaskItem(title: "Quiz 2 - Database Systems", course: "CSB02", dueDate: "Dec 12, 2024", status: "Completed", priority: "Medium"),
        TaskItem(title: "Project Presentation", course: "CSC03", dueDate: "Dec 20, 2024", status: "In Progress", priority: "High"),
        TaskItem(title: "Lab Report 3", course: "CSA01", dueDate: "Dec 18, 2024", status: "Pending", priority: "Low")
    ]
    
    var body: some View {
        NavigationView {
            VStack {
                // Header
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Text("Tasks & Assignments")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Spacer()
                    
                    // Placeholder for alignment
                    Image(systemName: "xmark")
                        .font(.title2)
                        .opacity(0)
                }
                .padding()
                
                // Tasks List
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(tasks) { task in
                            TaskItemCard(task: task)
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
        .navigationBarHidden(true)
    }
}

struct TaskItemCard: View {
    let task: TaskItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Task Header
            HStack {
                Text(task.title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .lineLimit(2)
                
                Spacer()
                
                Text(task.priority)
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(priorityColor(task.priority))
                    .cornerRadius(8)
            }
            
            // Course and Due Date
            HStack {
                Text(task.course)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.blue)
                
                Spacer()
                
                Text("Due: \(task.dueDate)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            // Status
            HStack {
                Spacer()
                
                Text(task.status)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(statusColor(task.status))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(statusColor(task.status).opacity(0.2))
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.3), radius: 4, x: 0, y: 2)
    }
    
    private func priorityColor(_ priority: String) -> Color {
        switch priority {
        case "High": return .red
        case "Medium": return .orange
        case "Low": return .green
        default: return .gray
        }
    }
    
    private func statusColor(_ status: String) -> Color {
        switch status {
        case "Completed": return .green
        case "In Progress": return .blue
        case "Pending": return .orange
        default: return .gray
        }
    }
}

// MARK: - Admin Notifications View

struct AdminNotificationsView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var notifications: [NotificationItem] = [
        NotificationItem(title: "Semester End Examinations", message: "End semester examinations will commence from January 5th, 2025. Please check your examination schedule on the student portal.", date: "Dec 8, 2024", isRead: false),
        NotificationItem(title: "Holiday Notice", message: "The university will remain closed from December 25th to January 1st for winter holidays.", date: "Dec 5, 2024", isRead: true),
        NotificationItem(title: "Library Hours Extended", message: "Library hours have been extended until 10 PM during examination period.", date: "Dec 3, 2024", isRead: true),
        NotificationItem(title: "Fee Payment Reminder", message: "Next semester fee payment deadline is December 31st, 2024. Late fees will be applicable after the deadline.", date: "Dec 1, 2024", isRead: false)
    ]
    
    var body: some View {
        NavigationView {
            VStack {
                // Header
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Text("Admin Notifications")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Spacer()
                    
                    Button(action: {
                        // Mark all as read
                        for i in notifications.indices {
                            notifications[i].isRead = true
                        }
                    }) {
                        Text("Mark All Read")
                            .font(.caption)
                            .foregroundColor(.blue)
                    }
                }
                .padding()
                
                // Notifications List
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach($notifications) { $notification in
                            NotificationCard(notification: $notification)
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
        .navigationBarHidden(true)
    }
}

// MARK: - Teacher Messages View

struct TeacherMessagesView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var messages: [MessageItem] = [
        MessageItem(title: "Assignment Extension", message: "Due to technical issues, Assignment 2 deadline has been extended to December 20th.", sender: "Dr. Smith - CSA01", date: "Dec 7, 2024", isRead: false),
        MessageItem(title: "Guest Lecture Announcement", message: "There will be a guest lecture on Machine Learning applications this Friday at 2 PM in Room 101.", sender: "Prof. Johnson - CSC03", date: "Dec 6, 2024", isRead: true),
        MessageItem(title: "Lab Schedule Change", message: "Tomorrow's lab session has been moved to Room 205 due to equipment maintenance in Room 203.", sender: "Dr. Williams - CSB02", date: "Dec 5, 2024", isRead: false),
        MessageItem(title: "Quiz Results", message: "Quiz 1 results have been published. Please check your grades on the portal.", sender: "Dr. Smith - CSA01", date: "Dec 4, 2024", isRead: true)
    ]
    
    var body: some View {
        NavigationView {
            VStack {
                // Header
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Text("Teacher Messages")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Spacer()
                    
                    Button(action: {
                        // Mark all as read
                        for i in messages.indices {
                            messages[i].isRead = true
                        }
                    }) {
                        Text("Mark All Read")
                            .font(.caption)
                            .foregroundColor(.blue)
                    }
                }
                .padding()
                
                // Messages List
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach($messages) { $message in
                            MessageCard(message: $message)
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
        .navigationBarHidden(true)
    }
}

struct NotificationCard: View {
    @Binding var notification: NotificationItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                HStack {
                    if !notification.isRead {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 8, height: 8)
                    }
                    
                    Text(notification.title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .lineLimit(2)
                }
                
                Spacer()
                
                Text(notification.date)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Text(notification.message)
                .font(.body)
                .foregroundColor(.primary)
                .lineSpacing(2)
        }
        .padding()
        .background(notification.isRead ? Color.white : Color.blue.opacity(0.05))
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
        .onTapGesture {
            notification.isRead = true
        }
    }
}

struct MessageCard: View {
    @Binding var message: MessageItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                HStack {
                    if !message.isRead {
                        Circle()
                            .fill(Color.green)
                            .frame(width: 8, height: 8)
                    }
                    
                    Text(message.title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .lineLimit(2)
                }
                
                Spacer()
                
                Text(message.date)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Text(message.sender)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.blue)
            
            Text(message.message)
                .font(.body)
                .foregroundColor(.primary)
                .lineSpacing(2)
        }
        .padding()
        .background(message.isRead ? Color.white : Color.green.opacity(0.05))
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
        .onTapGesture {
            message.isRead = true
        }
    }
}
