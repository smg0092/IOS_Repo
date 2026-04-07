import Foundation

struct AdventureNode {
    let description: String            // Text shown as the option (e.g., "Fight Back")
    let outcome: String                // Result after selecting this option
    let isSuccess: Bool                // Whether this outcome is a win or loss
    let nextChoices: [AdventureNode]? // Optional next-level branches
}

// MARK: - Pirate Path
let pirateAdventure = AdventureNode(
    description: "Become a Pirate",
    outcome: "You set sail on the high seas.",
    isSuccess: false,
    nextChoices: [
        AdventureNode(
            description: "Rob a Navy Vessel",
            outcome: "You were shot by cannons and died at sea. ☠️",
            isSuccess: false,
            nextChoices: nil
        ),
        AdventureNode(
            description: "Search for Buried Treasure",
            outcome: "You found a chest of gold! You're rich! 🏴‍☠️💰",
            isSuccess: true,
            nextChoices: nil
        )
    ]
)

// MARK: - Navy Path
let navyAdventure = AdventureNode(
    description: "Join a Navy Vessel",
    outcome: "You were kidnapped by pirates! 🏴‍☠️",
    isSuccess: false,
    nextChoices: [
        AdventureNode(
            description: "Fight Back",
            outcome: "You defeated the pirates and escaped! 🗡️🚢",
            isSuccess: true,
            nextChoices: nil
        ),
        AdventureNode(
            description: "Surrender",
            outcome: "The pirates threw you overboard. You died. ⚰️",
            isSuccess: false,
            nextChoices: nil
        )
    ]
)
