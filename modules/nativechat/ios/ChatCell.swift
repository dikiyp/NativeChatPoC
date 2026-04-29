import UIKit

class ChatCell: UICollectionViewCell {
    let bubbleView = UIView()
    let textLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    private func setupUI() {
        bubbleView.backgroundColor = .systemBlue
        bubbleView.layer.cornerRadius = 23
        bubbleView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(bubbleView)
        
        textLabel.textColor = .white
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        bubbleView.addSubview(textLabel)
        
        let widthConstraint = contentView.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width)
        widthConstraint.priority = .init(999)
        widthConstraint.isActive = true
        
        NSLayoutConstraint.activate([
            bubbleView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 4),
            bubbleView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -4),
            bubbleView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            bubbleView.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -40),
            
            textLabel.topAnchor.constraint(equalTo: bubbleView.topAnchor, constant: 12),
            textLabel.bottomAnchor.constraint(equalTo: bubbleView.bottomAnchor, constant: -12),
            textLabel.leadingAnchor.constraint(equalTo: bubbleView.leadingAnchor, constant: 16),
            textLabel.trailingAnchor.constraint(equalTo: bubbleView.trailingAnchor, constant: -16)
        ])
    }
    
    func configure(with text: String, isExpanded: Bool) {
        textLabel.text = text
        textLabel.numberOfLines = isExpanded ? 0 : 1
    }
    
    func toggleExpanded(isExpanded: Bool) {
        UIView.transition(with: textLabel, duration: 0.2, options: .transitionCrossDissolve) {
            self.textLabel.numberOfLines = isExpanded ? 0 : 1
        }
    }
}