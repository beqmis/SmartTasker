//
//  TaskDetailViewController.swift
//  SmartTasker
//
//  Created by Яков Демиденко on 9/5/25.
//

// TaskDetailViewController.swift
import UIKit
import SnapKit

class TaskDetailViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
    

    
    private let viewModel: TaskViewModel
    private var task: TaskEntity?

    init(viewModel: TaskViewModel, task: TaskEntity?) {
        self.viewModel = viewModel
        self.task = task
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    let titleTextField = UITextField()
    let detailsTextField = UITextField()
    
    let startDateTextField = UITextField()
    let endDateTextField = UITextField()
    let priorityTextField = UITextField()
    
    let centralPickerContainer = UIView()
    
    let startDatePicker = UIDatePicker()
    let endDatePicker = UIDatePicker()
    let priorityPicker = UIPickerView()
    
    let priorities = [1, 2, 3, 4, 5]
    
    let saveButton = UIButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .white
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(
                image: UIImage(systemName: "chevron.backward"),
                style: .plain,
                target: self,
                action: #selector(backTapped)
            )
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "trash"),
            style: .plain,
            target: self,
            action: #selector(deleteTapped)
            )
        
        
        // Настройка UI элементов
        setupUI()
        
        // Заполнение данных о задаче
        if let task = task {
            titleTextField.text = task.title
            detailsTextField.text = task.details
            startDateTextField.text = viewModel.formatDate(task.startDate)
            endDateTextField.text = viewModel.formatDate(task.endDate)
            priorityTextField.text = String(task.priority)
        }
    }
    
    // Метод для настройки UI
    func setupUI() {
        titleTextField.borderStyle = .roundedRect
        titleTextField.placeholder = "Введите название задачи"
        titleTextField.clearButtonMode = .whileEditing
        view.addSubview(titleTextField)
        titleTextField.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(30)
        }

        detailsTextField.borderStyle = .roundedRect
        detailsTextField.placeholder = "Введите описание задачи"
        detailsTextField.clearButtonMode = .whileEditing
        view.addSubview(detailsTextField)
        detailsTextField.snp.makeConstraints { make in
            make.top.equalTo(titleTextField.snp.bottom)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(60)
        }

        // Настройка startDateTextField для выбора даты начала
        startDateTextField.borderStyle = .roundedRect
        startDateTextField.placeholder = "Выберите дату начала"
        startDateTextField.inputView = startDatePicker
        startDateTextField.inputAccessoryView = createToolbar(selector: #selector(dismissStartDatePicker))
        view.addSubview(startDateTextField)
        startDateTextField.snp.makeConstraints { make in
            make.top.equalTo(detailsTextField.snp.bottom)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(30)
        }

        // Настройка endDateTextField для выбора даты окончания
        endDateTextField.borderStyle = .roundedRect
        endDateTextField.placeholder = "Выберите дату окончания"
        endDateTextField.inputView = endDatePicker
        endDateTextField.inputAccessoryView = createToolbar(selector: #selector(dismissEndDatePicker))
        view.addSubview(endDateTextField)
        endDateTextField.snp.makeConstraints { make in
            make.top.equalTo(startDateTextField.snp.bottom)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(30)
        }
        
        priorityTextField.borderStyle = .roundedRect
        priorityTextField.backgroundColor = .gray
        priorityTextField.placeholder = "Выберите приоритет"
        priorityTextField.inputView = priorityPicker
        priorityTextField.inputAccessoryView = createToolbar(selector: #selector(dismissPriorityPicker))
        view.addSubview(priorityTextField)
        priorityTextField.snp.makeConstraints { make in
            make.top.equalTo(endDateTextField.snp.bottom)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(30)
        }

        // Настройка кнопки "Сохранить"
        saveButton.setTitle("Сохранить", for: .normal)
        saveButton.backgroundColor = .blue
        saveButton.addTarget(self, action: #selector(saveButtonTapped), for: .touchUpInside)
        view.addSubview(saveButton)
        saveButton.snp.makeConstraints { make in
            make.top.equalTo(priorityTextField.snp.bottom)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(50)
        }

        // Устанавливаем делегаты для picker
        priorityPicker.delegate = self
        priorityPicker.dataSource = self

        // Устанавливаем начальные даты для DatePickers
        startDatePicker.date = Date()
        endDatePicker.date = Date().addingTimeInterval(3600)
        
        startDatePicker.preferredDatePickerStyle = .wheels
        endDatePicker.preferredDatePickerStyle   = .wheels
    }
    
    private func fillIfEditing() {
        guard let t = task else { return }
        title = "Редактирование"
        titleTextField.text = t.title
        detailsTextField.text = t.details

        startDatePicker.date = t.startDate
        endDatePicker.date = t.endDate

        startDateTextField.text = viewModel.formatDate(t.startDate)
        endDateTextField.text = viewModel.formatDate(t.endDate)

        if let idx = priorities.firstIndex(of: t.priority) {
            priorityPicker.selectRow(idx, inComponent: 0, animated: false)
            priorityTextField.text = "\(t.priority)"
        }
    }
    
    func createToolbar(selector: Selector) -> UIToolbar {
        //let toolbar = UIToolbar()
        
        let toolbar = UIToolbar(frame: CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: 44))
        
        let doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: selector)
        toolbar.setItems([doneButton], animated: false)
        return toolbar
    }

    
    @objc func dismissStartDatePicker() {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        startDateTextField.text = formatter.string(from: startDatePicker.date)
        startDateTextField.resignFirstResponder()
        print("GOGA")
    }

    @objc func dismissEndDatePicker() {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        endDateTextField.text = formatter.string(from: endDatePicker.date)
        endDateTextField.resignFirstResponder()
    }
    
    // Обработчик выбора приоритета
    @objc func dismissPriorityPicker() {
        let selectedRow = priorityPicker.selectedRow(inComponent: 0)
        priorityTextField.text = "\(priorities[selectedRow])"
        priorityTextField.resignFirstResponder()
    }
    
    @objc private func saveButtonTapped() {
        let title = (titleTextField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        let details = detailsTextField.text
        let start = startDatePicker.date
        let end = endDatePicker.date
        let prio = Int(priorityTextField.text ?? "") ?? 1

        if let t = task {
            // редактирование
            viewModel.updateTask(t,
                                 title: title.isEmpty ? "Без названия" : title,
                                 details: details,
                                 startDate: start,
                                 endDate: end,
                                 priority: prio)
        } else {
            // создание
            viewModel.addTask(title: title.isEmpty ? "Без названия" : title,
                              details: details,
                              startDate: start,
                              endDate: end,
                              priority: prio)
        }

        navigationController?.popViewController(animated: true)
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return priorities.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return "\(priorities[row])"
    }
    
    @objc func backTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc func deleteTapped() {
        guard let taskToDelete = task else { return }
        viewModel.deleteTask(taskToDelete)
        navigationController?.popViewController(animated: true)
    }
}
