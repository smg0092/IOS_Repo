import UIKit

class ViewController2: UIViewController {

    var amountInUSD: Int = 0
    var selectedCurrencies: [String] = []

    @IBOutlet weak var resultsStackView: UIStackView!

    let conversionRates: [String: Double] = [
        "CNY": 7.25,
        "GHS": 14.5,
        "KRW": 1380.0,
        "JPY": 159.0
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        displayResults()
    }

    func displayResults() {
        for currency in selectedCurrencies {
            guard let rate = conversionRates[currency] else { continue }

            let converted = Double(amountInUSD) * rate
            let label = UILabel()
            label.text = "\(currency): \(String(format: "%.2f", converted))"
            label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
            label.textColor = .label
            resultsStackView.addArrangedSubview(label)
        }
    }
}
