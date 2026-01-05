//
//  ViewController.swift
//  xylophone
//
//  Created by SHAIKH ASSIFFUDDIN on 05/01/26.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {

    private var audioPlayer: AVAudioPlayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


    @IBAction private func buttonTapped(_ sender: UIButton) {
        playSound(soundName: sender.titleLabel?.text ?? "")
    }
    
    private func playSound(soundName: String){
        // 1. Locate the file in the app bundle
            guard let url = Bundle.main.url(forResource: soundName, withExtension: "wav") else {
                print("Error: Could not find wav file")
                return
            }

            do {
                // 2. Configure audio session (optional, ensures playback even if muted)
                try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
                try AVAudioSession.sharedInstance().setActive(true)

                // 3. Initialize the player
                audioPlayer = try AVAudioPlayer(contentsOf: url)
                
                // 4. Play the sound
                audioPlayer?.play()
            } catch let error {
                print("Error playing sound: \(error.localizedDescription)")
            }
    }
}

