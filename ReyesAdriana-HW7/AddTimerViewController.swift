//
//  ReyesAdriana-HW7
//  EID: amr6834
//  Course: CS371L
//

import UIKit

class AddTimerViewController: UIViewController {

    // storyboard UI connections to text fields
    @IBOutlet weak var eventTextField: UITextField!
    @IBOutlet weak var locationTextField: UITextField!
    @IBOutlet weak var totalTimeTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    @IBAction func saveButtonTapped(_ sender: UIButton) {
        // can't save if anythings empty or the time isn't a number
        guard let eventText = eventTextField.text, !eventText.isEmpty,
              let locationText = locationTextField.text, !locationText.isEmpty,
              let timeText = totalTimeTextField.text,
              let totalTime = Int(timeText) else {
            let alert = UIAlertController(title: "Error", message: "Invalid input. You are missing one of the inputs or the time is not a number", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            print("Invalid input. Missing or invalid input")
            return
        }
        
        // make the new timer
        let newTimer = TimerData(event: eventText, location: locationText, remainingTime: totalTime)
        
        // add the timer just made to the global list
        globalTimers.append(newTimer)
        
        // go back to main view controller
        navigationController?.popViewController(animated: true)
    }
    
}
