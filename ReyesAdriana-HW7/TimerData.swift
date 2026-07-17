//
//  ReyesAdriana-HW7
//  EID: amr6834
//  Course: CS371L
//

import Foundation

// class for timer object
class TimerData {
    var event: String
    var location: String
    var remainingTime: Int
    
    init(event: String, location: String, remainingTime: Int) {
        self.event = event
        self.location = location
        self.remainingTime = remainingTime
    }
}

// global array to store all timers (data passing) for simplicity
var globalTimers: [TimerData] = [
    TimerData(event:"Test", location:"School", remainingTime: 45),
    TimerData(event:"Sample", location:"Home", remainingTime: 15)
]
