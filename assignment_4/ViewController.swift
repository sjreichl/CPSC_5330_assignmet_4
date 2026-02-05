//
//  ViewController.swift
//  assignment_4
//
//  Created by Troy David on 2/4/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var feeling_label: UILabel!
    @IBOutlet weak var feeling_slider: UISlider!
    @IBOutlet weak var date_picker: UIDatePicker!
    @IBOutlet weak var save_button: UIButton!
    @IBOutlet weak var saved_feeling_label: UILabel!
    var feelings : [String] =   ["Very Sad 😢",
                                 "Sad 🙁",
                                 "Neutral 😐",
                                 "Happy 🙂",
                                 "Very Happy 😀"]
    var feeling : String = " "
    
    override func viewDidLoad() {
        super.viewDidLoad()
        feeling_slider.minimumValue = 0
        feeling_slider.maximumValue = 99.99
        feeling_slider.value = 50
        update_feeling()
    }
    
    @IBAction func slider_changed(_ sender: Any) {
        update_feeling()
    }
    
    @IBAction func button_pressed(_ sender: Any) {
        save_feeling()
    }
    
    func update_feeling() {
        var feeling_idx : Int = Int(feeling_slider.value / 20)
        feeling = feelings[feeling_idx]
        feeling_label.text = "Feeling: " + feeling
    }
    
    func save_feeling() {
        var date_formatter : DateFormatter = DateFormatter()
        date_formatter.dateStyle = .long
        var date : String = date_formatter.string(from: date_picker.date)
        saved_feeling_label.text = "On " + date + " you felt " + feeling
    }

}

