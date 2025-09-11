//
//  TaskTableViewCell.swift
//  SmartTasker
//
//  Created by Яков Демиденко on 9/5/25.
//

// TaskTableViewCell.swift
import UIKit
import SnapKit

class TaskTableViewCell: UITableViewCell {
    let titleLabel = UILabel()
    let startDateLabel = UILabel()
    let endDateLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        [titleLabel, startDateLabel, endDateLabel].forEach { contentView.addSubview($0) }

        titleLabel.numberOfLines = 1
        startDateLabel.font = .systemFont(ofSize: 13)
        endDateLabel.font = .systemFont(ofSize: 13)

        titleLabel.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview().inset(16)
        }
        startDateLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(6)
            make.leading.equalTo(titleLabel)
            make.bottom.equalToSuperview().inset(12)
        }
        endDateLabel.snp.makeConstraints { make in
            make.centerY.equalTo(startDateLabel)
            make.leading.greaterThanOrEqualTo(startDateLabel.snp.trailing).offset(8)
            make.trailing.equalToSuperview().inset(16)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private static let df: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .medium
        return f
    }()
    
    func configure(with task: TaskEntity) {
        titleLabel.text = task.title
        startDateLabel.text = Self.df.string(from: task.startDate)
        endDateLabel.text = Self.df.string(from: task.endDate)
    }
}
