import UIKit

// MARK: - PhoneInputView
final class PhoneInputView: UIView {

    // MARK: - UI Components
    private let containerView: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(white: 0.97, alpha: 1)
        v.layer.cornerRadius = 12
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let flagLabel: UILabel = {
        let l = UILabel()
        l.text = "🇨🇳 +86"
        l.font = .systemFont(ofSize: 16)
        l.textColor = .black
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let divider: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(white: 0.8, alpha: 1)
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    let textField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "请输入手机号"
        tf.keyboardType = .phonePad
        tf.font = .systemFont(ofSize: 16)
        tf.clearButtonMode = .whileEditing
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    // MARK: - Setup
    private func setupUI() {
        addSubview(containerView)
        containerView.addSubview(flagLabel)
        containerView.addSubview(divider)
        containerView.addSubview(textField)

        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: topAnchor),
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor),
            containerView.heightAnchor.constraint(equalToConstant: 56),

            flagLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            flagLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            flagLabel.widthAnchor.constraint(equalToConstant: 72),

            divider.leadingAnchor.constraint(equalTo: flagLabel.trailingAnchor, constant: 8),
            divider.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            divider.widthAnchor.constraint(equalToConstant: 1),
            divider.heightAnchor.constraint(equalToConstant: 24),

            textField.leadingAnchor.constraint(equalTo: divider.trailingAnchor, constant: 12),
            textField.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            textField.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
        ])
    }

    // MARK: - Public
    var phoneNumber: String {
        return textField.text?.trimmingCharacters(in: .whitespaces) ?? ""
    }

    func setFocusBorder(_ focused: Bool) {
        containerView.layer.borderWidth = focused ? 1.5 : 0
        containerView.layer.borderColor = focused
            ? UIColor.systemBlue.cgColor
            : UIColor.clear.cgColor
    }
}
