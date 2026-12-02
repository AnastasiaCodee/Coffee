//
//  ViewController.swift
//  Coffee
//
//  Created by Анастасия on 27.11.2026.
//

import UIKit

class ViewController: UIViewController {

    @IBAction func UIButton_S(_ sender: Any) {
        
        updateButtonSelection(selectedButton: buttonS)
    }
    
    @IBAction func UIButton_M(_ sender: Any) {
        updateButtonSelection(selectedButton: buttonM)
    }
     
    @IBAction func UIButton_L(_ sender: Any) {
        updateButtonSelection(selectedButton: buttonL)
    }
    
    @IBOutlet weak var buttonS: UIButton!
    
    @IBOutlet weak var buttonM: UIButton!
    
    @IBOutlet weak var buttonL: UIButton!
    
    private func updateButtonSelection(selectedButton: UIButton) {
        
        let allButtons = [buttonS, buttonM, buttonL]
        for button in allButtons {
            button?.backgroundColor = .systemGray5
            button?.setTitleColor(.black, for: .normal)
        }
        
        selectedButton.backgroundColor = .systemGreen
        selectedButton.setTitleColor(.white, for: .normal)
    }
    
    @IBAction func addToCartTapped(_ sender: Any) {
        
        let alert = UIAlertController(title: nil,
                                      message : "Товар добвлен в корзину",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        self.present(alert,animated: true, completion: nil)
    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

