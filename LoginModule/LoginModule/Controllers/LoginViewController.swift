import UIKit

// MARK: - LoginViewController
final class LoginViewController: UIViewController {

    // MARK: - UI Components
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.keyboardDismissMode = .interactive
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    private let contentView: UIView = {
        let v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let logoImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.image = UIImage(systemName: "lock.shield.fill")
        iv.tintColor = .systemBlue
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.text = "欢迎登录"
        l.font = .systemFont(ofSize: 28, weight: .bold)
        l.textColor = .black
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let subtitleLabel: UILabel = {
        let l = UILabel()
        l.text = "使用手机号快速登录"
        l.font = .systemFont(ofSize: 15)
        l.textColor = .gray
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let phoneInputView = PhoneInputView()

    private let codeInputView = VerificationCodeView()

    private let loginButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("登录", for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        btn.setTitleColor(.white, for: .normal)
        btn.setTitleColor(UIColor.white.withAlphaComponent(0.6), for: .disabled)
        btn.backgroundColor = .systemBlue
        btn.layer.cornerRadius = 12
        btn.isEnabled = false
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()

    private let activityIndicator: UIActivityIndicatorView = {
        let ai = UIActivityIndicatorView(style: .medium)
        ai.color = .white
        ai.hidesWhenStopped = true
        ai.translatesAutoresizingMaskIntoConstraints = false
        return ai
    }()

    private let agreementLabel: UILabel = {
        let l = UILabel()
        l.numberOfLines = 2
        l.textAlignment = .center
        let text = "登录即代表同意《用户协议》和《隐私政策》"
        let attr = NSMutableAttributedString(string: text)
        attr.addAttribute(.foregroundColor, value: UIColor.gray, range: NSRange(location: 0, length: text.count))
        attr.addAttribute(.foregroundColor, value: UIColor.systemBlue,
                          range: (text as NSString).range(of: "《用户协议》"))
        attr.addAttribute(.foregroundColor, value: UIColor.systemBlue,
                          range: (text as NSString).range(of: "《隐私政策》"))
        attr.addAttribute(.font, value: UIFont.systemFont(ofSize: 12), range: NSRange(location: 0, length: text.count))
        l.attributedText = attr
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupActions()
        setupKeyboardObservers()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    // MARK: - Setup UI
    private func setupUI() {
        view.backgroundColor = .white

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        [logoImageView, titleLabel, subtitleLabel,
         phoneInputView, codeInputView, loginButton,
         activityIndicator, agreementLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            // Logo
            logoImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 60),
            logoImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 80),
            logoImageView.heightAnchor.constraint(equalToConstant: 80),

            // Title
            titleLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),

            // Subtitle
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            subtitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            subtitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),

            // Phone input
            phoneInputView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 48),
            phoneInputView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            phoneInputView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),

            // Code input
            codeInputView.topAnchor.constraint(equalTo: phoneInputView.bottomAnchor, constant: 16),
            codeInputView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            codeInputView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),

            // Login button
            loginButton.topAnchor.constraint(equalTo: codeInputView.bottomAnchor, constant: 32),
            loginButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            loginButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            loginButton.heightAnchor.constraint(equalToConstant: 52),

            // Activity indicator (centered inside login button)
            activityIndicator.centerXAnchor.constraint(equalTo: loginButton.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: loginButton.centerYAnchor),

            // Agreement
            agreementLabel.topAnchor.constraint(equalTo: loginButton.bottomAnchor, constant: 20),
            agreementLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            agreementLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            agreementLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
        ])
    }

    // MARK: - Actions
    private func setupActions() {
        // Send code button
        codeInputView.sendButton.addTarget(self, action: #selector(sendCodeTapped), for: .touchUpInside)

        // Login button
        loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)

        // Text field changes
        phoneInputView.textField.addTarget(self, action: #selector(fieldsChanged), for: .editingChanged)
        codeInputView.codeTextField.addTarget(self, action: #selector(fieldsChanged), for: .editingChanged)

        // Focus borders
        phoneInputView.textField.addTarget(self, action: #selector(phoneFocused), for: .editingDidBegin)
        phoneInputView.textField.addTarget(self, action: #selector(phoneBlurred), for: .editingDidEnd)
        codeInputView.codeTextField.addTarget(self, action: #selector(codeFocused), for: .editingDidBegin)
        codeInputView.codeTextField.addTarget(self, action: #selector(codeBlurred), for: .editingDidEnd)

        // Dismiss keyboard on tap
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    // MARK: - Button Handlers
    @objc private func sendCodeTapped() {
        let phone = phoneInputView.phoneNumber
        guard PhoneValidator.isValid(phone) else {
            showAlert(title: "提示", message: "请输入正确的手机号")
            return
        }

        codeInputView.sendButton.isEnabled = false

        NetworkManager.shared.sendSMSCode(phone: phone) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let response):
                if response.code == 0 {
                    self.codeInputView.startCountdown()
                    self.showToast("验证码已发送至 \(PhoneValidator.masked(phone))")
                } else {
                    self.codeInputView.resetButton()
                    self.showAlert(title: "发送失败", message: response.message)
                }
            case .failure(let error):
                self.codeInputView.resetButton()
                self.showAlert(title: "网络错误", message: error.localizedDescription ?? "请稍后重试")
            }
        }
    }

    @objc private func loginTapped() {
        let phone = phoneInputView.phoneNumber
        let code  = codeInputView.code

        guard PhoneValidator.isValid(phone) else {
            showAlert(title: "提示", message: "请输入正确的手机号")
            return
        }

        guard code.count == 6 else {
            showAlert(title: "提示", message: "请输入6位验证码")
            return
        }

        setLoading(true)

        NetworkManager.shared.login(phone: phone, code: code) { [weak self] result in
            guard let self = self else { return }
            self.setLoading(false)

            switch result {
            case .success(let response):
                if response.code == 0, let userData = response.data {
                    TokenManager.shared.save(userData: userData)
                    self.navigateToHome()
                } else {
                    self.showAlert(title: "登录失败", message: response.message)
                }
            case .failure(let error):
                self.showAlert(title: "登录失败", message: error.localizedDescription ?? "网络错误，请稍后重试")
            }
        }
    }

    @objc private func fieldsChanged() {
        let phoneValid = PhoneValidator.isValid(phoneInputView.phoneNumber)
        let codeValid  = codeInputView.code.count == 6

        // Enable send button only when phone is valid
        codeInputView.sendButton.isEnabled = phoneValid

        // Enable login button when both are valid
        loginButton.isEnabled = phoneValid && codeValid
        loginButton.backgroundColor = (phoneValid && codeValid)
            ? .systemBlue
            : UIColor.systemBlue.withAlphaComponent(0.4)
    }

    // MARK: - Focus
    @objc private func phoneFocused() { phoneInputView.setFocusBorder(true) }
    @objc private func phoneBlurred()  { phoneInputView.setFocusBorder(false) }
    @objc private func codeFocused()   { codeInputView.setFocusBorder(true) }
    @objc private func codeBlurred()   { codeInputView.setFocusBorder(false) }
    @objc private func dismissKeyboard() { view.endEditing(true) }

    // MARK: - Navigation
    private func navigateToHome() {
        let homeVC = HomeViewController()
        let nav = UINavigationController(rootViewController: homeVC)
        nav.modalPresentationStyle = .fullScreen
        nav.modalTransitionStyle   = .crossDissolve
        present(nav, animated: true)
    }

    // MARK: - Helpers
    private func setLoading(_ loading: Bool) {
        loginButton.isEnabled = !loading
        loginButton.setTitle(loading ? "" : "登录", for: .normal)
        if loading { activityIndicator.startAnimating() } else { activityIndicator.stopAnimating() }
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }

    private func showToast(_ message: String) {
        let toast = UILabel()
        toast.text = message
        toast.font = .systemFont(ofSize: 14)
        toast.textColor = .white
        toast.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        toast.textAlignment = .center
        toast.layer.cornerRadius = 20
        toast.clipsToBounds = true
        toast.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(toast)

        NSLayoutConstraint.activate([
            toast.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -80),
            toast.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            toast.widthAnchor.constraint(lessThanOrEqualTo: view.widthAnchor, constant: -48),
            toast.heightAnchor.constraint(equalToConstant: 40),
            toast.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 40),
            toast.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -40),
        ])

        UIView.animate(withDuration: 0.3, delay: 2.0, options: [], animations: {
            toast.alpha = 0
        }, completion: { _ in
            toast.removeFromSuperview()
        })
    }

    // MARK: - Keyboard
    private func setupKeyboardObservers() {
        NotificationCenter.default.addObserver(
            self, selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(
            self, selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification, object: nil)
    }

    @objc private func keyboardWillShow(_ n: Notification) {
        guard let kbFrame = n.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        scrollView.contentInset.bottom = kbFrame.height + 16
    }

    @objc private func keyboardWillHide(_ n: Notification) {
        scrollView.contentInset.bottom = 0
    }
}
