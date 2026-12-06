
import UIKit

class ViewController: UIViewController {

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        showConnectionAlert()
    }

    func showConnectionAlert() {
        let alert = UIAlertController(
            title: "SkenderajCity",
            message: "Sorry we couldn’t connect to SkenderajCity Servers please check your connection or try again later",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(
            title: "OK",
            style: .default,
            handler: { _ in
                self.showFailedScreen()
            }
        ))

        alert.addAction(UIAlertAction(
            title: "Retry",
            style: .default,
            handler: { _ in
                self.showConnectionAlert()
            }
        ))

        present(alert, animated: true)
    }

    func showFailedScreen() {
        view.backgroundColor = .black

        let label = UILabel()
        label.text = "Failed to connect"
        label.textColor = .white
        label.font = .systemFont(ofSize: 20)
        label.textAlignment = .center

        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}
