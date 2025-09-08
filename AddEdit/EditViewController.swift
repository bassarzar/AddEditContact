import UIKit

class EditViewController: UIViewController {
    
    @IBOutlet weak var name: UITextField!
    @IBOutlet weak var surname: UITextField!
    @IBOutlet weak var phoneNumber: UITextField!
    
    var person: Person?
    var originalPhone: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let person = person {
            name.text = person.name
            surname.text = person.surname
            phoneNumber.text = person.phoneNumber
            originalPhone = person.phoneNumber
        }
    }
    
    @IBAction func editPerson(_ sender: Any) {
        
        guard let editedName = name.text, !editedName.isEmpty,
              let editedSurname = surname.text, !editedSurname.isEmpty,
              let editedPhone = phoneNumber.text, !editedPhone.isEmpty else {
            print("Error: Missing information")
            return
        }
        
        do {
            if let data = UserDefaults.standard.data(forKey: "PersonArray") {
                var array = try JSONDecoder().decode([Person].self, from: data)
                
                if let index = array.firstIndex(where: { $0.phoneNumber == originalPhone }) {
                    array[index].name = editedName
                    array[index].surname = editedSurname
                    array[index].phoneNumber = editedPhone
                    
                    let encodedData = try JSONEncoder().encode(array)
                    UserDefaults.standard.set(encodedData, forKey: "PersonArray")
                    
                    print("Contact updated successfully")
                } else {
                    print("Person not found")
                }
            }
        } catch {
            print("Unable to update: \(error)")
        }
        
        name.text = ""
        surname.text = ""
        phoneNumber.text = ""
        
        navigationController?.popViewController(animated: true)
    }
}
