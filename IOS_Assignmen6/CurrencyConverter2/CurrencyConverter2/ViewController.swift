import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var usdTextField: UITextField!

    @IBOutlet weak var yuanSwitch: UISwitch!
    
    @IBOutlet weak var yenSwitch: UISwitch!
    @IBOutlet weak var wonSwitch: UISwitch!
    @IBOutlet weak var cediSwitch: UISwitch!


  
    var usdAmount: Int = 0
    var selectedCurrencies: [String] = []


    override func viewDidLoad() {
        super.viewDidLoad()
    }


    @IBAction func convertButtonTapped(_ sender: UIButton) {
        guard let text = usdTextField.text, let amount = Int(text) else {
            showError("Please enter a valid whole number in USD.")
            return
        }
        
        usdAmount = amount
        selectedCurrencies = []
        if yuanSwitch.isOn { selectedCurrencies.append("CNY") }
        if cediSwitch.isOn { selectedCurrencies.append("GHS") }
        if wonSwitch.isOn  { selectedCurrencies.append("KRW") }
        if yenSwitch.isOn  { selectedCurrencies.append("JPY") }

        if selectedCurrencies.isEmpty {
            showError("Please select at least one currency to convert.")
            return
        }

        performSegue(withIdentifier: "showResultsSegue", sender: self)
    }


    func showError(_ message: String) {
        let alert = UIAlertController(title: "Input Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }


    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showResultsSegue",
           let destinationVC = segue.destination as? ViewController2 {
            destinationVC.amountInUSD = usdAmount
            destinationVC.selectedCurrencies = selectedCurrencies
        }
    }
}

