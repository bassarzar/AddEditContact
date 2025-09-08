import UIKit

class TableViewController: UITableViewController {

    var personArray: [Person] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        do {
            if let data = UserDefaults.standard.data(forKey: "PersonArray") {
                let array = try JSONDecoder().decode([Person].self, from: data)
                personArray = array
                tableView.reloadData()
            }
        } catch {
            print("Unable to decode: \(error)")
        }
    }
    
    func savePersons() {
        do {
            let encodedData = try JSONEncoder().encode(personArray)
            UserDefaults.standard.set(encodedData, forKey: "PersonArray")
        } catch {
            print("Unable to encode: \(error)")
        }
    }

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return personArray.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "Cell")
        
        let person = personArray[indexPath.row]
        cell.textLabel?.text = "\(person.name) \(person.surname)"
        cell.detailTextLabel?.text = person.phoneNumber
        
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = storyboard?.instantiateViewController(identifier: "EditViewController") as! EditViewController
        vc.person = personArray[indexPath.row]
        
        navigationController?.show(vc, sender: self)
    }

    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        
        if editingStyle == .delete {
            personArray.remove(at: indexPath.row)
            savePersons()
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
}
