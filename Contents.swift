import UIKit

class Weapon {
    var weaponType:String
    let weaponDamage:Int
    
    init(weaponType:String) {
        self.weaponType = weaponType
        switch weaponType {
        case "dagger":
            self.weaponDamage = 4
        case "axe":
            self.weaponDamage = 6
        case "staff":
            self.weaponDamage = 6
        case "sword":
            self.weaponDamage = 10
        default:
            self.weaponDamage = 1
            self.weaponType = "bare hands"
        }
    }
}

class Armor {
    let armorType:String
    let armorClass:Int
    
    init(armorType:String) {
        switch armorType {
        case "plate":
            self.armorClass = 2
            self.armorType = "plate"
        case "chain":
            self.armorClass = 5
            self.armorType = "chain"
        case "leather":
            self.armorClass = 8
            self.armorType = "leather"
        default:
            self.armorClass = 10
            self.armorType = "none"
            
            
        }
    }
}

class RPGCharacter {
    var name:String
    var armorObject:Armor
    var weaponObject:Weapon
    var defaultArmor:Armor
    var defaultWeapon:Weapon
    
    var health:Int
    var isDefeated:Bool
    var spellPoints:Int
    var maxHealth:Int
    
    init(name:String) {
        self.name = name
        self.health = 0
        self.maxHealth = 0
        self.isDefeated = false
        self.spellPoints = 0
        self.defaultArmor = Armor(armorType:"none")
        self.defaultWeapon = Weapon(weaponType:"bare hands")
        self.armorObject = defaultArmor
        self.weaponObject = defaultWeapon
    }
    
    func wield(weaponObject:Weapon) {
        self.weaponObject = weaponObject
        print("\(self.name) is now wielding a(n) \(self.weaponObject.weaponType)")
    }
    
    func unwield() {
        self.weaponObject = self.defaultWeapon
        print("\(self.name) is no longer wielding anything.")
    }
    
    func putOnArmor(armorObject:Armor) {
        self.armorObject = armorObject
        print("\(self.name) is now wearing \(self.armorObject.armorType)")
    }
    
    func takeOffArmor() {
        self.armorObject = defaultArmor
        print("\(self.name) is no longer wearing any armor.")
    }
    
    func fight(opponent:RPGCharacter) {
        print("\(self.name) attacks \(opponent.name) with a(n) \(self.weaponObject.weaponType)")
        var dmg:Int = self.weaponObject.weaponDamage
        opponent.health -= dmg
        print("\(self.name) does \(dmg) damage to \(opponent.name)")
        print("\(opponent.name) is now down to \(opponent.health) health")
        opponent.checkForDefeat()
        
    }
    
    func show() {
        print(self.name)
        print("  Current Health: " + String(health))
        print("  Current Spell Points: " + String(spellPoints))
        print("  Wielding: " + self.weaponObject.weaponType)
        print("  Wearing: " + self.armorObject.armorType)
        print("  Armor Class: " + String(self.armorObject.armorClass))
    }
    
    func checkForDefeat() {
        if health <= 0 {
            print(self.name + " has been defeated!")
            isDefeated = true
        }
    }
}

class Fighter: RPGCharacter {

    
    override init(name:String) {
        super.init(name:name)
        self.health = 40
        self.spellPoints = 0
        self.maxHealth = 40
    }
    
    
}

class Wizard: RPGCharacter {
    let validWeapons:[String] = ["staff", "dagger"]
    override init(name:String) {
        super.init(name:name)
        self.spellPoints = 20
        self.health = 16
        self.maxHealth = 16
    }
    
    override func wield(weaponObject:Weapon) {
        if !(validWeapons.contains(weaponObject.weaponType)) {
            print("\(self.name) cannot wield \(weaponObject.weaponType) as a wizard.")
        } else {
            super.wield(weaponObject:weaponObject)
        }
    }
    
    override func putOnArmor(armorObject: Armor) {
        print("\(self.name) cannot wear armor as a wizard.")
    }
    
    func castSpell(spellName:String, target:RPGCharacter) {
        switch spellName {
        case "Fireball":
            print("\(self.name) casts Fireball at \(target.name)")
            if (self.spellPoints < 3) {
                print("Insufficient spell points")
            } else {
                target.health -= 5
                self.spellPoints -= 3
                print("\(self.name) does 5 damage to \(target.name)")
                print("\(target.name) is now down to \(target.health) health")
                target.checkForDefeat()
            }
        case "Lightning Bolt":
            print("\(self.name) casts Lightning Bolt at \(target.name)")
            if (self.spellPoints < 10) {
                print("Insufficient spell points")
            } else {
                target.health -= 10
                self.spellPoints -= 10
                print("\(self.name) does 10 damage to \(target.name)")
                print("\(target.name) is now down to \(target.health) health")
                target.checkForDefeat()
            }
        case "Heal":
            if (self.spellPoints < 6) {
                print("Insufficient spell points")
            } else {
                print("\(self.name) heals \(self.name) for 6 health points")
                self.health = min(health + 6, maxHealth)
                self.spellPoints -= 6
                print("\(self.name) is now at \(self.health) health")
            }
        default:
            print("Unknown spell name. Spell failed.")
        }
    }
}

// top level code
let plateMail = Armor(armorType: "plate")
let chianMail = Armor(armorType: "chain")
let sword = Weapon(weaponType: "sword")
let staff = Weapon(weaponType: "staff")
let axe = Weapon(weaponType: "axe")

let gandalf = Wizard(name: "Gandalf the Grey")
gandalf.wield(weaponObject: staff)

let aragorn = Fighter(name: "Aragorn")
aragorn.putOnArmor(armorObject: plateMail)
aragorn.wield(weaponObject: axe)

gandalf.show()
aragorn.show()

gandalf.castSpell(spellName: "Fireball", target: aragorn)
aragorn.fight(opponent: gandalf)

gandalf.show()
aragorn.show()

gandalf.castSpell(spellName: "Lightning Bolt", target:aragorn)
aragorn.wield(weaponObject: sword)

gandalf.show()
aragorn.show()

gandalf.castSpell(spellName: "Heal", target: gandalf)
aragorn.fight(opponent: gandalf)

gandalf.fight(opponent: aragorn)
aragorn.fight(opponent: gandalf)

gandalf.show()
aragorn.show()
