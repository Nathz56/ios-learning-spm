//
//  LoginView.swift
//  exam1
//
//  Created by Yonathan Hilkia on 26/11/26.
//

import UIKit

class LoginView: UIViewController, LoginPresenterToView {
    
    var presenter: LoginViewToPresenter?

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var usernameField: UITextField!
    @IBOutlet weak var passwordField: UITextField!
    @IBOutlet weak var loginBtn: UIButton!
    @IBOutlet weak var registerBtn: UIButton!
    @IBOutlet weak var confirmBtn: UIButton!
    
    private var yoSpinner: YoSpinner?
    var auth: AuthType?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
        
    private func setupUI() {
        setupTextField()
        setupButton()
        setupLabel()
    }
    
    private func setupLabel() {
        titleLbl.text = ScreenTitle.defaultTtl.rawValue
    }
    private func setupTextField() {
        usernameField.placeholder = "Enter your username here"
        passwordField.placeholder = "Enter your password here"
    }
    
    private func setupButton() {
        loginBtn.backgroundColor =  .YoColor.blue
        loginBtn.setTitle("Login", for: .normal)
        loginBtn.addTarget(self, action: #selector(onClickLoginBtn), for: .touchUpInside)
        
        registerBtn.setTitle("Register", for: .normal)
        registerBtn.backgroundColor =  .YoColor.blue
        registerBtn.addTarget(self, action: #selector(onClickRegisterBtn), for: .touchUpInside)
        
        confirmBtn.setTitle("Confirm", for: .normal)
        confirmBtn.backgroundColor =  .YoColor.blue
        confirmBtn.addTarget(self, action: #selector(onConfirm), for: .touchUpInside)
    }
    
    func updateAuthType(_ auth: AuthType) {
        if auth == .login {
            titleLbl.text = ScreenTitle.loginTtl.rawValue
            registerBtn.isHidden = true
        } else if auth == .register {
            titleLbl.text = ScreenTitle.registerTtl.rawValue
            loginBtn.isHidden = true
        }
    }
    
    @objc func onClickLoginBtn() {
        updateAuthType(.login)
    }
    
    @objc func onClickRegisterBtn() {
        updateAuthType(.register)
//        presenter?.didTapRegisterBtn(username: username, password: password)
    }
    
    @objc func onConfirm() {
        
    }
}

extension LoginView {
    
    func showLoading() {
        self.yoSpinner?.show(in: self.view)
    }
    
    func hideLoading() {
        self.yoSpinner?.hide()
    }
}
