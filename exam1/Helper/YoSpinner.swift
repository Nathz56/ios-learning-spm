//
//  YoSpinner.swift
//  exam1
//
//  Created by Yonathan Hilkia on 01/12/26.
//


import UIKit

final class YoSpinner: UIView {

    private let box = UIView()
    private let indicator = UIActivityIndicatorView(style: .large)

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        backgroundColor = UIColor.black.withAlphaComponent(0.3)
        translatesAutoresizingMaskIntoConstraints = false
        alpha = 0

        box.backgroundColor = .systemBackground
        box.layer.cornerRadius = 12
        box.translatesAutoresizingMaskIntoConstraints = false

        indicator.color = .systemBlue
        indicator.translatesAutoresizingMaskIntoConstraints = false

        addSubview(box)
        box.addSubview(indicator)

        NSLayoutConstraint.activate([
            box.centerXAnchor.constraint(equalTo: centerXAnchor),
            box.centerYAnchor.constraint(equalTo: centerYAnchor),
            box.widthAnchor.constraint(equalToConstant: 80),
            box.heightAnchor.constraint(equalToConstant: 80),

            indicator.centerXAnchor.constraint(equalTo: box.centerXAnchor),
            indicator.centerYAnchor.constraint(equalTo: box.centerYAnchor)
        ])
    }

    func show(in parent: UIView) {
        guard superview == nil else { return }
        parent.addSubview(self)

        NSLayoutConstraint.activate([
            topAnchor.constraint(equalTo: parent.topAnchor),
            bottomAnchor.constraint(equalTo: parent.bottomAnchor),
            leadingAnchor.constraint(equalTo: parent.leadingAnchor),
            trailingAnchor.constraint(equalTo: parent.trailingAnchor)
        ])

        indicator.startAnimating()
        UIView.animate(withDuration: 0.2) { self.alpha = 1 }
    }

    func hide() {
        UIView.animate(withDuration: 0.2, animations: {
            self.alpha = 0
        }, completion: { _ in
            self.indicator.stopAnimating()
            self.removeFromSuperview()
        })
    }
}