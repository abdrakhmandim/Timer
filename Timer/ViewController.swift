//
//  ViewController.swift
//  Timer
//
//  Created by User on 23.03.2026.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var dataPickerFrom: UIDatePicker!
    
    @IBOutlet weak var dataPickerTo: UIDatePicker!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "SecondVC" {
            if let vc = segue.destination as? SecondViewController {
                vc.fromDate = dataPickerFrom.date
                vc.toDate = dataPickerTo.date
            }
        }
    }
}

