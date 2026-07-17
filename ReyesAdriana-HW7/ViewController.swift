//
//  ReyesAdriana-HW7
//  EID: amr6834
//  Course: CS371L
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    // storybaord UI connection to table view
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // so that the table events will work
        tableView.dataSource = self
        tableView.delegate = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // every time come back to table view screen ( either finishing a countdown or
        // after addimg a new timer), tables gets reloaded to show times
        tableView.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // # of rows = # of timers in the global array
        return globalTimers.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // take out the cell
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "TimerCell", for: indexPath) as? TimerTableViewCell else {
            return UITableViewCell()
        }
        
        // get the specific timer for this row
        let currentTimer = globalTimers[indexPath.row]
        
        // put the right numbers in the labels on the cell
        cell.eventDataLabel.text = currentTimer.event
        cell.locationDataLabel.text = currentTimer.location
        cell.timeDataLabel.text = "\(currentTimer.remainingTime)"
        
        return cell
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // if new destination is CountdownViewController
        if let destinationVC = segue.destination as? CountdownViewController {
            // see which row was tapped
            if let selectedIndexPath = tableView.indexPathForSelectedRow {
                // pass selected timer index to
                destinationVC.timerIndex = selectedIndexPath.row
                
                // deselct so the row will un highlight
                tableView.deselectRow(at: selectedIndexPath, animated: true)
            }
        }
    }

}

