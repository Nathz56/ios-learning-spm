//
//  HomeCryptoView.swift
//  exam1
//
//  Created by Yonathan Hilkia on 26/11/26.
//

import UIKit

final class HomeCryptoView: UIViewController {
    
    @IBOutlet weak var headerLabel: UILabel!
    
    init() {
        super.init(nibName: String(describing: HomeCryptoView.self), bundle: Bundle(for: HomeCryptoView.self))
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupLabel()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    private func setupLabel() {
        headerLabel.text = "Test1"
        headerLabel.textAlignment = .center
    }
    
}
