import SwiftUI

struct TaskCreationView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: 15) {
                Image(systemName: "doc.text.fill")
                    .font(.system(size: 50))
                    .foregroundColor(.green)
                
                Text("Task & Material Creation")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Create tasks and upload materials for your courses")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .background(Color.green.opacity(0.05))
            
            // Tab Selection
            Picker("Content Type", selection: $selectedTab) {
                Text("Create Task").tag(0)
                Text("Upload Material").tag(1)
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()
            
            // Content
            if selectedTab == 0 {
                TaskCreationTab()
            } else {
                MaterialUploadTab()
            }
        }
    }
}

struct TaskCreationTab: View {
    @State private var selectedCourse = "Select Course"
    @State private var taskTitle = ""
    @State private var taskDescription = ""
    @State private var dueDate = Date()
    @State private var priority = "Medium"
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    private let courses = ["CSA01 - Data Structures", "CSB02 - Database Management", "CSC03 - Web Development"]
    private let priorities = ["Low", "Medium", "High"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Course Selection
                VStack(alignment: .leading, spacing: 8) {
                    Text("Select Course")
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    Menu {
                        ForEach(courses, id: \.self) { course in
                            Button(course) {
                                selectedCourse = course
                            }
                        }
                    } label: {
                        HStack {
                            Text(selectedCourse)
                                .foregroundColor(selectedCourse == "Select Course" ? .gray : .primary)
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
                
                // Task Title ✅ moved inside correctly
                VStack(alignment: .leading, spacing: 8) {
                    Text("Task Title")
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    TextField("Enter task title", text: $taskTitle)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                }
                
                // Task Description
                VStack(alignment: .leading, spacing: 8) {
                    Text("Task Description")
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    TextEditor(text: $taskDescription)
                        .frame(minHeight: 100)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                }
                
                // Due Date
                VStack(alignment: .leading, spacing: 8) {
                    Text("Due Date")
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    DatePicker("Select Due Date", selection: $dueDate, displayedComponents: [.date, .hourAndMinute])
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                }
                
                // Priority Selection
                VStack(alignment: .leading, spacing: 8) {
                    Text("Priority")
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
                
                // Create Task Button
                Button(action: {
                    createTask()
                }) {
                    Text("Create Task")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(isTaskFormValid() ? Color.green : Color.gray)
                        .cornerRadius(10)
                }
                .disabled(!isTaskFormValid())
            }
            .padding(.horizontal)
            .padding(.vertical, 20)
        }
        .alert("Task Creation", isPresented: $showingAlert) {
            Button("OK") { resetTaskForm() }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func isTaskFormValid() -> Bool {
        return selectedCourse != "Select Course" &&
               !taskTitle.isEmpty &&
               !taskDescription.isEmpty
    }
    
    private func createTask() {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        
        alertMessage = "Task '\(taskTitle)' has been created successfully!\n\nCourse: \(selectedCourse)\nDue Date: \(formatter.string(from: dueDate))\nPriority: \(priority)"
        showingAlert = true
    }
    
    private func resetTaskForm() {
        selectedCourse = "Select Course"
        taskTitle = ""
        taskDescription = ""
        dueDate = Date()
        priority = "Medium"
    }
}

struct MaterialUploadTab: View {
    @State private var selectedCourse = "Select Course"
    @State private var materialTitle = ""
    @State private var materialType = "PDF"
    @State private var materialDescription = ""
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    private let courses = ["CSA01 - Data Structures", "CSB02 - Database Management", "CSC03 - Web Development"]
    private let materialTypes = ["PDF", "DOC", "PPT", "VIDEO", "OTHER"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Course Selection
                VStack(alignment: .leading, spacing: 8) {
                    Text("Select Course")
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    Menu {
                        ForEach(courses, id: \.self) { course in
                            Button(course) {
                                selectedCourse = course
                            }
                        }
                    } label: {
                        HStack {
                            Text(selectedCourse)
                                .foregroundColor(selectedCourse == "Select Course" ? .gray : .primary)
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
                
                // Material Title
                VStack(alignment: .leading, spacing: 8) {
                    Text("Material Title")
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    TextField("Enter material title", text: $materialTitle)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                }
                
                // Material Type
                VStack(alignment: .leading, spacing: 8) {
                    Text("Material Type")
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    Menu {
                        ForEach(materialTypes, id: \.self) { type in
                            Button(type) {
                                materialType = type
                            }
                        }
                    } label: {
                        HStack {
                            Text(materialType)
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
                
                // Material Description
                VStack(alignment: .leading, spacing: 8) {
                    Text("Description (Optional)")
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    TextEditor(text: $materialDescription)
                        .frame(minHeight: 80)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
                }
                
                // File Upload Placeholder
                VStack(alignment: .leading, spacing: 8) {
                    Text("Upload File")
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    Button(action: {
                        // TODO: implement file upload
                    }) {
                        VStack(spacing: 10) {
                            Image(systemName: "cloud.upload")
                                .font(.system(size: 30))
                                .foregroundColor(.green)
                            
                            Text("Tap to upload file")
                                .font(.body)
                                .foregroundColor(.green)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 80)
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.green, style: StrokeStyle(lineWidth: 2, dash: [5]))
                        )
                    }
                }
                
                // Upload Material Button
                Button(action: {
                    uploadMaterial()
                }) {
                    Text("Upload Material")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(isMaterialFormValid() ? Color.green : Color.gray)
                        .cornerRadius(10)
                }
                .disabled(!isMaterialFormValid())
            }
            .padding(.horizontal)
            .padding(.vertical, 20)
        }
        .alert("Material Upload", isPresented: $showingAlert) {
            Button("OK") { resetMaterialForm() }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func isMaterialFormValid() -> Bool {
        return selectedCourse != "Select Course" && !materialTitle.isEmpty
    }
    
    private func uploadMaterial() {
        alertMessage = "Material '\(materialTitle)' has been uploaded successfully!\n\nCourse: \(selectedCourse)\nType: \(materialType)"
        showingAlert = true
    }
    
    private func resetMaterialForm() {
        selectedCourse = "Select Course"
        materialTitle = ""
        materialType = "PDF"
        materialDescription = ""
    }
}
