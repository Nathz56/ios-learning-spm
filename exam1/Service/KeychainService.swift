//
//  KeychainService.swift
//  exam1
//
//  Created by Yonathan Hilkia on 01/12/26.
//

import Foundation
import Security

protocol KeychainServiceProtocol {
    func saveCredentials(_ context: LoginViewModel) -> Bool
    func getCredentials() -> (LoginViewModel)?
}

final class KeychainService: KeychainServiceProtocol {
    
    private let service = Bundle.main.bundleIdentifier ?? "com.example.app"
    private let account = "user_credentials"
    
    func saveCredentials(_ context: LoginViewModel) -> Bool {
        
        let credentials: [String: String] = [
            "username": context.username ?? "",
            "password": context.password ?? ""
        ]
        
        guard let data = try? JSONSerialization.data(
            withJSONObject: credentials
        ) else {
            return false
        }
        
        //        _ = deleteCredentials()
        
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: data,
            kSecAttrAccessible as String:
                kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        ]
        
        return SecItemAdd(query as CFDictionary, nil) == errSecSuccess
    }
    
    func getCredentials() -> LoginViewModel? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var result: CFTypeRef?
        
        let status = SecItemCopyMatching(
            query as CFDictionary,
            &result
        )
        
        guard status == errSecSuccess,
              let data = result as? Data,
              let credentials = try? JSONSerialization.jsonObject(
                with: data
              ) as? [String: String],
              let username = credentials["username"],
              let password = credentials["password"] else {
            return nil
        }
        
        return LoginViewModel(
            username: username,
            password: password
        )
    }
}
