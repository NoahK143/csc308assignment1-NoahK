//
//  ViewController.swift
//  csc308assignment1
//
//  Created by Kellinghaus, Noah M. on 2/4/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var inputText: UITextField!
    @IBOutlet weak var resultText: UILabel!
    @IBOutlet weak var selectUnitButton: UIButton!
    
    enum ConversionType {
        case mphToKph, kphToMph, cToF, fToC
    }
    
    var currentType: ConversionType = .mphToKph
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func unitButtonTap(_ sender: UIButton) {
        let alert = UIAlertController(title: "Select Conversion", message: nil, preferredStyle: .actionSheet)
        
        
        alert.addAction(UIAlertAction(title: "MPH to KPH", style: .default) { _ in
            self.currentType = .mphToKph
            self.selectUnitButton.setTitle("Mph to Kph", for: .normal)
        })
        
        alert.addAction(UIAlertAction(title: "KPH to MPH", style: .default) { _ in             self.currentType = .kphToMph
            self.selectUnitButton.setTitle("kph to Mph", for: .normal)
        })
    
        alert.addAction(UIAlertAction(title: "Celcius to Fahrenheit", style: .default) { _ in         self.currentType = .cToF
            self.selectUnitButton.setTitle("C to F", for: .normal)
        })
        
        alert.addAction(UIAlertAction(title: "Fahrenheit to Celcius", style: .default) { _ in         self.currentType = .fToC
            self.selectUnitButton.setTitle("F to C", for: .normal)
        })
    
        present(alert, animated: true)
    }
    
    
    
    @IBAction func calcButtonTap(_ sender: UIButton) {
        guard let text = inputText.text, let value = Double(text) else {
            resultText.text = "Please enter a Valid Number"
            return
        }
        
        var result = 0.0
        var unitSuffix = " "
        
        switch currentType {
        case .mphToKph:
            result = value * 0.621371
            unitSuffix = "Kph"
        case .kphToMph:
            result = value / 0.621371
            unitSuffix = "Mph"
        case .cToF:
            result = (value * 9/5) + 32
            unitSuffix = "F"
        case .fToC:
            result = (value - 32) * 5/9
            unitSuffix = "C"
            
        }
        
        resultText.text = String(format: "%.2f %@", result, unitSuffix)
        
    }
    
}

