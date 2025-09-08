import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var name: UITextField!
    @IBOutlet weak var surname: UITextField!
    @IBOutlet weak var phoneNumber: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func addPerson(_ sender: Any) {
        let personName = name.text!
        let personSurname = surname.text!
        let personPhone = phoneNumber.text!
        
        let newPerson = Person(name: personName, surname: personSurname, phoneNumber: personPhone)
        
        do {
            if let data = UserDefaults.standard.data(forKey: "PersonArray") {
                var array = try JSONDecoder().decode([Person].self, from: data)
                array.append(newPerson)
                
                let encodedData = try JSONEncoder().encode(array)
                UserDefaults.standard.set(encodedData, forKey: "PersonArray")
            } else {
                let encodedData = try JSONEncoder().encode([newPerson])
                UserDefaults.standard.set(encodedData, forKey: "PersonArray")
            }
        } catch {
            print("Unable to encode: \(error)")
        }
        
        name.text = ""
        surname.text = ""
        phoneNumber.text = ""
    }
}
