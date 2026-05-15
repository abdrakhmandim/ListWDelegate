//
//  ViewController.swift
//  ListWDelegate
//
//  Created by User on 14.05.2026.
//

import UIKit

protocol ViewControllerDelegate: AnyObject {
    func ViewController(_ vc: ViewController, didEnterText text: String)
}


class ViewController: UIViewController, UIGestureRecognizerDelegate {

    
    @IBOutlet weak var uiView: UIView!
    @IBOutlet weak var input: UITextField!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    
    var delegate: ViewControllerDelegate?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        uiView.layer.cornerRadius = 15
        
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(dismissView))
        tap.delegate = self
        view.addGestureRecognizer(tap)
        
    }
    
    @objc func dismissView() {
        dismiss(animated: true)
    }
    
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        if (touch.view?.isDescendant(of: uiView))! {
            return false
        } else {
            return true
        }
    }
    
    @IBAction func addText(_ sender: Any) {
        let text = input.text ?? ""
        delegate?.ViewController(self, didEnterText: text)
        dismiss(animated: true)
    }
}

