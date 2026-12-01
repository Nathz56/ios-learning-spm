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
    
    func updateTitle(_ auth: AuthType) {
        titleLbl.text = auth == .login ? ScreenTitle.loginTtl.rawValue : ScreenTitle.registerTtl.rawValue
    }
    
    @objc func onClickLoginBtn() {
        updateTitle(.login)
    }
    
    @objc func onClickRegisterBtn() {
        updateTitle(.register)
    }
    
    @objc func onConfirm() {
        loginBtn.isHidden = false
        registerBtn.isHidden = false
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
