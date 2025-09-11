//
//  TaskViewController.swift
//  SmartTasker
//
//  Created by Яков Демиденко on 9/5/25.
//

import Foundation
import UIKit
import Combine


class TaskViewController: UIViewController,UITableViewDelegate,UITableViewDataSource {
    
    private let viewModel:TaskViewModel
    private let tableView:UITableView = UITableView()
    private let addTaskButton:UIButton = UIButton()
    private var cancellables: Set<AnyCancellable> = []
    
    init(viewModel: TaskViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")}
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.view.backgroundColor = .white
        self.title = "Задачи"
        
        setupAddTaskButton()
        viewModel.loadTasks()

        tableView.frame = self.view.bounds
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(TaskTableViewCell.self, forCellReuseIdentifier: "TaskCell")
        self.view.addSubview(tableView)
        
        self.view.addSubview(addTaskButton)
        
        viewModel.$tasks
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.tableView.reloadData()
            }
            .store(in: &cancellables)
    }
    

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfTasks()
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TaskCell", for: indexPath) as! TaskTableViewCell
        cell.configure(with: viewModel.task(at: indexPath.row))
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let entity = viewModel.task(at: indexPath.row)
        let vc = TaskDetailViewController(viewModel: viewModel, task: entity) // редактирование
        navigationController?.pushViewController(vc, animated: true)
    }

    private func setupAddTaskButton() {
        addTaskButton.setTitle("Добавить задачу", for: .normal)
        addTaskButton.backgroundColor = .blue
        addTaskButton.frame = CGRect(x: 20, y: view.frame.height - 80, width: view.frame.width - 40, height: 50)
        addTaskButton.addTarget(self, action: #selector(addTaskButtonTapped), for: .touchUpInside)
        view.addSubview(addTaskButton)
    }

    @objc private func addTaskButtonTapped() {
        let addVC = TaskDetailViewController(viewModel: viewModel, task: nil) // создание
        navigationController?.pushViewController(addVC, animated: true)
    }
    
}
