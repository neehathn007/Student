
import SwiftUI

struct CoursesView: View {
    @State private var approvedCourses = [
        Course(code: "CSA01", name: "Data Structures", slot: "A"),
        Course(code: "CSB02", name: "Database Management", slot: "B"),
        Course(code: "CSC03", name: "Web Development", slot: "C")
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header
                Text("My Courses")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding()
                
                if approvedCourses.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "book.closed")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        
                        Text("No courses enrolled yet")
                            .font(.title3)
                            .foregroundColor(.gray)
                        
                        Text("Visit the Enrollment page to enroll in courses")
                            .font(.body)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                } else {
                    LazyVStack(spacing: 15) {
                        ForEach(approvedCourses, id: \.code) { course in
                            NavigationLink(destination: CourseDetailView(course: course)) {
                                ApprovedCourseCard(course: course)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
    }
}

struct ApprovedCourseCard: View {
    let course: Course
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text(course.code)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
                
                Text(course.name)
                    .font(.body)
                    .foregroundColor(.primary)
                
                HStack {
                    Text("Slot: \(course.slot)")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    Spacer()
                    
                    Text("Active")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.green)
                        .cornerRadius(8)
                }
            }
            
            Spacer()
            
            VStack {
                Image(systemName: "book")
                    .font(.title2)
                    .foregroundColor(.blue)
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.blue)
                    .padding(.top, 5)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.3), radius: 5, x: 0, y: 2)
    }
}

struct CourseDetailView: View {
    let course: Course
    @State private var materials = [
        CourseMaterial(title: "Lecture 1: Introduction", type: "PDF"),
        CourseMaterial(title: "Assignment 1", type: "DOC"),
        CourseMaterial(title: "Lab Exercise 1", type: "PDF")
    ]
    
    @State private var tasks = [
        Task(title: "Assignment 1 Submission", dueDate: "Dec 15, 2024", status: "Pending"),
        Task(title: "Quiz 1", dueDate: "Dec 10, 2024", status: "Completed"),
        Task(title: "Project Proposal", dueDate: "Dec 20, 2024", status: "Pending")
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Course Header
                VStack(spacing: 10) {
                    Text(course.code)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                    
                    Text(course.name)
                        .font(.title2)
                        .foregroundColor(.primary)
                    
                    Text("Slot: \(course.slot)")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color.blue.opacity(0.1))
                .cornerRadius(15)
                .padding(.horizontal)
                
                // Materials Section
                VStack(alignment: .leading, spacing: 15) {
                    Text("Course Materials")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .padding(.horizontal)
                    
                    LazyVStack(spacing: 10) {
                        ForEach(materials, id: \.title) { material in
                            MaterialRow(material: material)
                        }
                    }
                    .padding(.horizontal)
                }
                
                // Tasks Section
                VStack(alignment: .leading, spacing: 15) {
                    Text("Tasks & Assignments")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .padding(.horizontal)
                    
                    LazyVStack(spacing: 10) {
                        ForEach(tasks, id: \.title) { task in
                            TaskRow(task: task)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct MaterialRow: View {
    let material: CourseMaterial
    
    var body: some View {
        HStack {
            Image(systemName: material.type == "PDF" ? "doc.fill" : "doc.text.fill")
                .foregroundColor(.blue)
                .font(.title3)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(material.title)
                    .font(.body)
                    .fontWeight(.medium)
                
                Text(material.type)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Button(action: {
                // Handle download
            }) {
                Image(systemName: "arrow.down.circle")
                    .foregroundColor(.blue)
                    .font(.title3)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
    }
}

struct TaskRow: View {
    let task: Task
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(task.title)
                    .font(.body)
                    .fontWeight(.medium)
                
                Text("Due: \(task.dueDate)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Text(task.status)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(task.status == "Completed" ? .green : .orange)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(task.status == "Completed" ? Color.green.opacity(0.2) : Color.orange.opacity(0.2))
                .cornerRadius(8)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
    }
}

struct CourseMaterial {
    let title: String
    let type: String
}

struct Task {
    let title: String
    let dueDate: String
    let status: String
}
