//
//  TaskViewModel.swift
//  SmartTasker
//
//  Created by Яков Демиденко on 9/5/25.
//

import Foundation
import Combine
import SwiftData

@MainActor
class TaskViewModel {
    @Published private(set) var tasks: [TaskEntity] = []
    
    let context: ModelContext
    var cancellables: Set<AnyCancellable> = []
    
    //конструктор при запуске
    init(context: ModelContext) {
            self.context = context
            loadTasks()
        }
    
    //загрузка задач
    func loadTasks() {
            let descriptor = FetchDescriptor<TaskEntity>(
                sortBy: [SortDescriptor(\.startDate, order: .forward)]
            )
            tasks = (try? context.fetch(descriptor)) ?? []
        }
    func deleteTask(_ task: TaskEntity) {
        // Remove from tasks array
        if let index = tasks.firstIndex(of: task) {
            tasks.remove(at: index)
        }

        // Remove from context (CoreData)
        context.delete(task)
        try? context.save()
    }
    
    func numberOfTasks() -> Int {
        return tasks.count
    }
    
    func task(at index: Int) -> TaskEntity {
        tasks[index]
    }
    
    func addTask(title: String,
                 details: String?,
                 startDate: Date,
                 endDate: Date,
                 priority: Int) {
        let task = TaskEntity(title: title,
                              details: details,
                              startDate: startDate,
                              endDate: endDate,
                              priority: priority)
        context.insert(task)
        try? context.save()
        tasks.append(task)     // обновим список
    }

    func updateTask(_ task: TaskEntity,
                    title: String,
                    details: String?,
                    startDate: Date,
                    endDate: Date,
                    priority: Int) {
        task.title = title
        task.details = details
        task.startDate = startDate
        task.endDate = endDate
        task.priority = priority

        try? context.save()

        // Заставим @Published эмитнуть (ссылочные типы меняются “внутри”)
        tasks = tasks
    }
    
    func formatDate(_ date: Date) -> String {
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            return formatter.string(from: date)
        }
    
    
    
}
