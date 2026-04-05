//
//  SecondViewController.swift
//  Timer
//
//  Created by User on 23.03.2026.
//

import UIKit

class SecondViewController: UIViewController {
    
    @IBOutlet weak var labelFrom: UILabel!
    
    @IBOutlet weak var labelTo: UILabel!
    
    @IBOutlet weak var labelTimer: UILabel!
    
    var fromDate: Date?
    var toDate: Date?
    
    var timer: Timer?
    var isTimeRunning = false
    var savedTime: Date?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let fromDate {
            labelFrom.text = formatter.string(from: fromDate)
        }
        if let toDate {
            labelTo.text = formatter.string(from: toDate)
        }
         if let fromDate {
           labelTimer.text = formatter.string(from: fromDate)
            savedTime = fromDate
        }
    }

    
    let formatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "d MMMM yyyy, E HH:mm"
        f.locale = Locale(identifier: "ru_RU") // чтобы месяцы были по-русски
        return f
    }()
        
  
       @objc func updateLabel() {
            guard let from = fromDate, let end = toDate else { return }
            if from >= end {
                timer?.invalidate()
                return
            }
            labelTimer.text = formatter.string(from: from)
            fromDate = Calendar.current.date(byAdding: .hour, value: 1, to: from)
           }
    
    
    @IBAction func startTime(_ sender: Any) {
        if isTimeRunning { return }
        
            isTimeRunning = true
           
            timer = Timer.scheduledTimer(timeInterval: 1,
                                         target: self,
                                         selector: #selector(updateLabel),
                                         userInfo: nil,
                                         repeats: true)
        }
    
    @IBAction func stopTime(_ sender: Any) {
        timer?.invalidate()
        isTimeRunning = false
    }
    
    @IBAction func restartTime(_ sender: Any) {
        timer?.invalidate()
        isTimeRunning = false
        
        fromDate = savedTime
        isTimeRunning = true
        timer = Timer.scheduledTimer(timeInterval: 1,
                                     target: self,
                                     selector: #selector(updateLabel),
                                     userInfo: nil,
                                     repeats: true)
    }
}



