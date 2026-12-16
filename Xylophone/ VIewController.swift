//
//  ViewController.swift
//  Xylophone
//
//  Created by Angela Yu on 27/01/2016.
//  Copyright © 2016 London App Brewery. All rights reserved.
//

import UIKit
import AVFoundation

class ViewController: UIViewController, AVAudioPlayerDelegate{
    
    // initialize audioPlayer
    private var audioPlayer: AVAudioPlayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func notePressed(_ sender: UIButton) {
        
        // play sound
        playSound(sender)
    }
    
    // a function that play sounds based on sender tag
    func playSound(_ sender: UIButton){
        // set up the soundURL given sender's tag
        guard let url = Bundle.main.url(forResource: "note\(sender.tag)", withExtension: "wav") else {
            print("Missing audio for key \(sender.tag)")
            return
        }
        do {
            let player = try AVAudioPlayer(contentsOf: url)
            audioPlayer = player
            player.play()
        } catch {
            print(error)
        }
    }
}
