//
//  InputViewController.swift
//  CurrencyConverter
//
//  Created by user942908 on 11/27/25.
//

import UIKit

class InputViewController: UIViewController {

    @IBOutlet weak var usdField: UITextField!
    @IBOutlet weak var errorLabel: UILabel!

    @IBOutlet weak var c1Switch: UISwitch!
    @IBOutlet weak var c2Switch: UISwitch!
    @IBOutlet weak var c3Switch: UISwitch!
    @IBOutlet weak var c4Switch: UISwitch!

    override func viewDidLoad() {
        super.viewDidLoad()
        errorLabel.isHidden = true
    }

    func validateInput() -> Int? {
        guard let text = usdField.text,
              let value = Int(text) else {
            return nil
        }
        return value
    }

    @IBAction func convertPressed(_ sender: UIButton) {
        if validateInput() != nil {
            performSegue(withIdentifier: "showResults", sender: self)
        } else {
            errorLabel.text = "Enter a valid integer"
            errorLabel.isHidden = false
        }
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showResults" {
            guard let dest = segue.destination as? ResultsViewController else { return }

            
            let amount = Int(usdField.text ?? "") ?? 0

            var selected: [String] = []
            if c1Switch.isOn { selected.append("C1") }
            if c2Switch.isOn { selected.append("C2") }
            if c3Switch.isOn { selected.append("C3") }
            if c4Switch.isOn { selected.append("C4") }

            dest.usdAmount = amount
            dest.selectedCurrencies = selected
        }
    }

}



