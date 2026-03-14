import UIKit

// MARK: - VerificationCodeView
final class VerificationCodeView: UIView {

    // MARK: - UI Components
    private let containerView: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(white: 0.97, alpha: 1)
        v.layer.cornerRadius = 12
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    let codeTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "请输入验证码"
        tf.keyboardType = .numberPad
        tf.font = .systemFont(ofSize: 16)
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    let sendButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("获取验证码", for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 14, weight: .medium)
        btn.setTitleColor(.systemBlue, for: .normal)
        btn.setTitleColor(.gray, for: .disabled)
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()

    // MARK: - Countdown
    private var countdownTimer: Timer?
    private var countdown = 60

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    deinit {
        countdownTimer?.invalidate()
    }

    // MARK: - Setup
    private func setupUI() {
        addSubview(containerView)
        containerView.addSubview(codeTextField)
        containerView.addSubview(sendButton)

        let divider = UIView()
        divider.backgroundColor = UIColor(white: 0.8, alpha: 1)
        divider.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(divider)

        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: topAnchor),
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor),
            containerView.heightAnchor.constraint(equalToConstant: 56),

            codeTextField.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            codeTextField.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),

            divider.leadingAnchor.constraint(equalTo: codeTextField.trailingAnchor, constant: 8),
            divider.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            divider.widthAnchor.constraint(equalToConstant: 1),
            divider.heightAnchor.constraint(equalToConstant: 24),

            sendButton.leadingAnchor.constraint(equalTo: divider.trailingAnchor, constant: 8),
            sendButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            sendButton.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            sendButton.widthAnchor.constraint(equalToConstant: 96),
        ])
    }

    // MARK: - Public
    var code: String {
        return codeTextField.text?.trimmingCharacters(in: .whitespaces) ?? ""
    }

    func setFocusBorder(_ focused: Bool) {
        containerView.layer.borderWidth = focused ? 1.5 : 0
        containerView.layer.borderColor = focused
            ? UIColor.systemBlue.cgColor
            : UIColor.clear.cgColor
    }

    /// Start 60-second countdown after sending code
    func startCountdown() {
        countdown = 60
        sendButton.isEnabled = false
        countdownTimer?.invalidate()
        countdownTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            self.countdown -= 1
            if self.countdown <= 0 {
                self.countdownTimer?.invalidate()
                self.sendButton.isEnabled = true
                self.sendButton.setTitle("重新获取", for: .normal)
            } else {
                self.sendButton.setTitle("\(self.countdown)s 后重试", for: .disabled)
            }
        }
    }

    func resetButton() {
        countdownTimer?.invalidate()
        sendButton.isEnabled = true
        sendButton.setTitle("获取验证码", for: .normal)
    }
}
