
import UIKit
import FirebaseAuth

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        let loginButton = UIButton(type: .system)
        loginButton.setTitle("Login Anonymously", for: .normal)
        loginButton.addTarget(self, action: #selector(login), for: .touchUpInside)

        loginButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(loginButton)

        NSLayoutConstraint.activate([
            loginButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loginButton.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    @objc func login() {
        Auth.auth().signInAnonymously { (authResult, error) in
            if let error = error {
                print("Login failed: \(error)")
                return
            }
            print("User logged in: \(authResult?.user.uid ?? "")")
        }
    }
}
