//
//  TeacherNotifyView.swift
//  StudentDashboard
//
//  Created by SAIL on 06/09/25.
//


import SwiftUI

struct TeacherNotifyView: View {
    @State private var selectedSlot = "Select Slot"
    @State private var messageTitle = ""
    @State private var messageContent = ""
    @State private var priority = "Medium"
    @State private var showingAlert = false
    @State private var alertMessage = ""
    @State private var sentMessages: [TeacherMessage] = []
    
    private let slots = ["All Slots", "Slot A", "Slot B", "Slot C", "Slot D"]
    private let priorities = ["Low", "Medium", "High"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Header
                VStack(spacing: 15) {
                    Image(systemName: "bell.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.green)
                    
                    Text("Send Notification")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Send messages to students in specific slots")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .background(Color.green.opacity(0.05))
                .cornerRadius(15)
                .padding(.horizontal)
                
                // Message Form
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
                    
                    // Message Title
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Message Title")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextField("Enter message title", text: $messageTitle)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                    }
                    
                    // Message Content
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Message Content")
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        TextEditor(text: $messageContent)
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
                                    .foregroundColor(.green)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                        }
                    }
                    
                    // Send Message Button
                    Button(action: {
                        sendMessage()
                    }) {
                        HStack {
                            Image(systemName: "paperplane.fill")
                            Text("Send Message")
                        }
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(isFormValid() ? Color.green : Color.gray)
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
                            .foregroundColor(.green)
                            .frame(maxWidth: .infinity)
                            .frame(height: 45)
                            .background(Color.green.opacity(0.1))
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal)
                
                // Recent Messages Section
                if !sentMessages.isEmpty {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Recent Messages")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                        
                        LazyVStack(spacing: 10) {
                            ForEach(sentMessages.reversed(), id: \.id) { message in
                                RecentMessageCard(message: message)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical)
        }
        .alert("Message Sent", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func isFormValid() -> Bool {
        return selectedSlot != "Select Slot" &&
               !messageTitle.isEmpty &&
               !messageContent.isEmpty
    }
    
    private func sendMessage() {
        let newMessage = TeacherMessage(
            title: messageTitle,
            content: messageContent,
            slot: selectedSlot,
            priority: priority,
            timestamp: Date()
        )
        
        sentMessages.append(newMessage)
        
        let recipientText = selectedSlot == "All Slots" ? "all students" : "students in \(selectedSlot)"
        alertMessage = "Message '\(messageTitle)' has been sent to \(recipientText) successfully!"
        showingAlert = true
        
        clearForm()
    }
    
    private func clearForm() {
        selectedSlot = "Select Slot"
        messageTitle = ""
        messageContent = ""
        priority = "Medium"
    }
}

struct RecentMessageCard: View {
    let message: TeacherMessage
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(message.title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .lineLimit(1)
                
                Spacer()
                
                Text(message.priority)
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(priorityColor(message.priority))
                    .cornerRadius(8)
            }
            
            Text(message.content)
                .font(.body)
                .foregroundColor(.primary)
                .lineLimit(3)
                .lineSpacing(2)
            
            HStack {
                HStack {
                    Image(systemName: "location")
                        .font(.caption)
                        .foregroundColor(.green)
                    
                    Text(message.slot)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.green)
                }
                
                Spacer()
                
                Text(formatDate(message.timestamp))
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

struct TeacherMessage {
    let id = UUID()
    let title: String
    let content: String
    let slot: String
    let priority: String
    let timestamp: Date
}