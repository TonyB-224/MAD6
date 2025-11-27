//
//  ResultsViewController.swift
//  CurrencyConverter
//
//  Created by user942908 on 11/27/25.
//

import UIKit

class ResultsViewController: UIViewController {

    var usdAmount: Int = 0
    var selectedCurrencies: [String] = []

    let model = CurrencyConverterModel()

    @IBOutlet weak var usdLabel: UILabel!

    @IBOutlet weak var c1Label: UILabel!
    @IBOutlet weak var c2Label: UILabel!
    @IBOutlet weak var c3Label: UILabel!
    @IBOutlet weak var c4Label: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        usdLabel.text = "Amount in USD: \(usdAmount)"

        let results = model.convert(usdAmount, for: selectedCurrencies)

        // Hide all by default
        [c1Label, c2Label, c3Label, c4Label].forEach { $0?.isHidden = true }

        if let r = results["C1"] {
            c1Label.isHidden = false
            c1Label.text = "Currency 1: \(String(format: "%.2f", r))"
        }
        if let r = results["C2"] {
            c2Label.isHidden = false
            c2Label.text = "Currency 2: \(String(format: "%.2f", r))"
        }
        if let r = results["C3"] {
            c3Label.isHidden = false
            c3Label.text = "Currency 3: \(String(format: "%.2f", r))"
        }
        if let r = results["C4"] {
            c4Label.isHidden = false
            c4Label.text = "Currency 4: \(String(format: "%.2f", r))"
        }
    }
}

