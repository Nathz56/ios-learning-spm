//
//  LoginPresenter.swift
//  exam1
//
//  Created by Yonathan Hilkia on 26/11/26.
//

import UIKit

class LoginPresenter: LoginViewToPresenter {
    
    weak var view: LoginPresenterToView?
    var interactor: LoginPresenterToInteractor?
    var router: LoginPresenterToRouter?
    var context: LoginViewModel
    
    init(context: LoginViewModel) {
        self.context = context
    }
    
    var auth: AuthType = .login
    
    func getCurrentAuth() {
        
    }
    
    func didTapRegisterBtn(username: String, password: String) {
        view?.showLoading()
        context.username = username
        context.password = password
        //nanti interactor cek disini
    }
    
    func didTapLoginBtn() {
        view?.showLoading()
        // interactor check keychain terdaftar
    }
}
