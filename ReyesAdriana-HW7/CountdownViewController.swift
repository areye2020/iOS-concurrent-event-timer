//
//  ReyesAdriana-HW7
//  EID: amr6834
//  Course: CS371L
//

import UIKit

class CountdownViewController: UIViewController {
    
    // storyboard UI connections to labels
    @IBOutlet weak var eventDataLabel: UILabel!
    @IBOutlet weak var locationDataLabel: UILabel!
    @IBOutlet weak var remainingTimeLabel: UILabel!
    
    // to hold the index from the main view controller
    var timerIndex: Int!
    
    // background thread queue
    var countdownQueue: DispatchQueue!
    
    // flag to stop the while loop when leave the screen
    var isCountingDown = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // load the UI with the timers data
        let currentTimer = globalTimers[timerIndex]
        eventDataLabel.text = currentTimer.event
        locationDataLabel.text = currentTimer.location
        remainingTimeLabel.text = "\(currentTimer.remainingTime)"

    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        // start countdown when view is fully on screen
        isCountingDown = true
        
        // queue with .utility QoS like from class
        countdownQueue = DispatchQueue(label: "myCountdownQueue", qos: .utility)
        
        // background thread
        countdownQueue.async {
            self.runCountdown()
        }
    }
    
    func runCountdown() {
        
        // while loop with boolean flag
        while isCountingDown {
            
            // 1 second = 1,000,000  micro seconds
            usleep(1_000_000)
            
            // back button pressed
            if !isCountingDown {
                break
            }
            
            // get the current timer from global array
            let currentTimer = globalTimers[timerIndex]
            
            // decrease the timer as long as its > 0
            if currentTimer.remainingTime > 0 {
                currentTimer.remainingTime -= 1
                
                // changes to the UI go on the main thread
                DispatchQueue.main.async {
                    self.remainingTimeLabel.text = "\(currentTimer.remainingTime)"
                }
            } else {
                // once hit 0, stop loop
                isCountingDown = false
            }
        }
    }
    
    // when back button is tapped
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        // change flag to make sure countdown pauses & updaetes main vc
        isCountingDown = false
        
    }
}
