//
//  TaskModel.swift
//  SmartTasker
//
//  Created by Яков Демиденко on 9/5/25.
//

import Foundation
import SwiftData

@Model
final class TaskEntity {
    var id: UUID
    var title: String
    var details: String?
    var startDate: Date
    var endDate: Date
    var priority: Int

    init(id: UUID = UUID(),
         title: String,
         details: String? = nil,
         startDate: Date,
         endDate: Date,
         priority: Int) {
        self.id = id
        self.title = title
        self.details = details
        self.startDate = startDate
        self.endDate = endDate
        self.priority = priority
    }
}
