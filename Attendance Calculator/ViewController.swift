//
//  ViewController.swift
//  Attendance Calculator
//
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var attendedTextField: UITextField!
    
    @IBOutlet weak var totalClassesTextField: UITextField!
    
    @IBOutlet weak var thresholdTextField: UITextField!
    
    @IBOutlet weak var percentageLabel: UILabel!
    
    @IBOutlet weak var messageLabel: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    @IBAction func calculateTapped(_ sender: UIButton) {
        
        guard let attendedText = attendedTextField.text,
              let totalText = totalClassesTextField.text,
              let thresholdText = thresholdTextField.text,
              let attended = Int(attendedText),
              let total = Int(totalText),
              let threshold = Double(thresholdText) else {
            
            percentageLabel.text = "Attendance: --"
            messageLabel.text = "Please enter valid numbers."
            return
        }
        
        if total <= 0 {
            percentageLabel.text = "Attendance: --"
            messageLabel.text = "Total classes must be greater than 0."
            return
        }
        
        if attended < 0 || attended > total {
            percentageLabel.text = "Attendance: --"
            messageLabel.text = "Attended classes cannot be greater than total classes."
            return
        }
        
        if threshold < 0 || threshold > 100 {
            percentageLabel.text = "Attendance: --"
            messageLabel.text = "Threshold must be between 0 and 100."
            return
        }
        
        let percentage = (attended / total) * 100
        
        percentageLabel.text = String(format: "Attendance: %.2f%%", percentage)
        
        if percentage >= threshold {
            messageLabel.text = "Eligible for attendance requirement."
        } else {
            messageLabel.text = "Not eligible for attendance requirement."
        }
    }


}

