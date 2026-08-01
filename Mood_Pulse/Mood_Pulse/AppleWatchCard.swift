//
//  AppleWatchCard.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//
import SwiftUI
import WatchConnectivity
class PhoneSessionDelegate: NSObject, WCSessionDelegate {
    func session(_ session: WCSession, didReceiveMessage message: [String : Any]) {
        // Handle received feelings entry
    }
    
    func sessionDidBecomeInactive(_ session: WCSession) {
        // Empty implementation
    }
    
    func sessionDidDeactivate(_ session: WCSession) {
        // Empty implementation
    }
    
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        // Empty implementation
    }
    
    static let shared = PhoneSessionDelegate()
    static func activate() {
        let session = WCSession.default
        session.delegate = shared
        session.activate()
        // Remember to call PhoneSessionDelegate.activate() from an appropriate location,
        // such as inside AppDelegate or when the View appears.
    }
}

