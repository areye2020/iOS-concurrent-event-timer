//
//  ReyesAdriana-HW7
//  EID: amr6834
//  Course: CS371L
//

import UIKit

class TimerTableViewCell: UITableViewCell {

    // storyboard UI connections
    @IBOutlet weak var eventDataLabel: UILabel!
    @IBOutlet weak var locationDataLabel: UILabel!
    @IBOutlet weak var timeDataLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
