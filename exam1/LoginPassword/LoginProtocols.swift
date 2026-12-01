//
//  LoginProtocols.swift
//  exam1
//
//  Created by Yonathan Hilkia on 26/11/26.
//

protocol LoginPresenterToView: AnyObject {
    
    var presenter: LoginViewToPresenter? { get set }
    
//    func showError(error: String)
    func showLoading()
    func hideLoading()
    func updateAuthType(_ auth: AuthType)
//    func showSuccess()
    
}

protocol LoginViewToPresenter: AnyObject {
    
    var interactor: LoginPresenterToInteractor? { get set }
    var router: LoginPresenterToRouter? { get set }
    var view: LoginPresenterToView? { get set }
        
//    func updateTitle(_ auth: AuthType)
    func didTapRegisterBtn(username: String, password: String)
}

protocol LoginPresenterToInteractor: AnyObject {
    
    var presenter: LoginInteractorToPresenter? { get set }
}

protocol LoginPresenterToRouter: AnyObject {
    
    
}

protocol LoginInteractorToPresenter: AnyObject {
    
}
