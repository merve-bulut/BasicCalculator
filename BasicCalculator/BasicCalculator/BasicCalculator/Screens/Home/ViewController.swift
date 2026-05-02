//
//  ViewController.swift
//  BasicCalculator
//
//  Created by Merve Bulut on 19.04.2026.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var resultLabel: UILabel!
    @IBOutlet weak var processLabel: UILabel!
    
    enum mathOperators: Int {
        case addition = 10
        case subtraction
        case multiplication
        case division
        case modulus
    }
    
    var result : String = ""
    var processValue : String = ""
    var operation : mathOperators? = nil
    var pastValue : Double = 0
    var currentValue : Double = 0

    @IBAction func numberPressed(_ sender: UIButton) {
        // this constraint shows which number clicked
        let num = sender.tag
        if result == "" {
            result = String(num)
        }
        else {
            result = clarify(result: result)
            result += String(num)
        }
        resultLabel.text = result
        processValue += result
        currentValue = Double(result) ?? 0
    }

    @IBAction func operationPressed(_ sender: UIButton) {
        // this constraint shows which operation clicked
        let operationName = sender.tag
        if operation != nil {
            return
        }
        if let oprtnName = mathOperators(rawValue: operationName) {
            operation = oprtnName
        }
        
        let valueWithDot: String = convertCommaToDot(result: result)
        pastValue = Double(valueWithDot) ?? 0
        
        guard let oprtn = operation else { return }

        switch oprtn {
        case .addition:
            result += "+"
        case .subtraction:
            result += "-"
        case .multiplication:
            result += "x"
        case .division:
            result += "÷"
        case .modulus:
            result += "%"
        }
        processValue = result
        resultLabel.text = processValue
        result = ""
    }

    @IBAction func commaButton(_ sender: UIButton) {
        if result.contains(",") == false {
            result += ","
        }
        resultLabel.text = result
    }

    @IBAction func deleteButton(_ sender: UIButton) {
        clear()
        resultLabel.text = result
        processLabel.text = ""
    }
    
    func clear() {
        result = ""
        operation = nil
        pastValue = 0
        currentValue = 0
    }

    @IBAction func equalButton(_ sender: UIButton) {
        var dividedByZero : Bool = false
        let valueWithDot : String = convertCommaToDot(result: result)
        currentValue = Double(valueWithDot) ?? 0
        
        guard let oprtn = operation else { return }

        switch oprtn {
        case .addition:
            result = String(pastValue + currentValue)
        case .subtraction:
            result = String(pastValue - currentValue)
        case .multiplication:
            result = String(pastValue * currentValue)
        case .division:
            if currentValue == 0 {
                dividedByZero = true
            }
            else {
                result = String(pastValue / currentValue)
            }
        case .modulus:
            if currentValue == 0 {
                dividedByZero = true
            }
            else {
                result = String(pastValue.truncatingRemainder(dividingBy: currentValue))
            }
        }
        
        let valueWithComma = convertDotToComma(result: result)
        let clearValue = clarify(result: valueWithComma)
        if dividedByZero == false {
            resultLabel.text = clearValue
        }
        else {
            resultLabel.text = "Undefined"
        }
        processLabel.text = processValue
        clear()
    }
    
    @IBAction func absoluteButton(_ sender: UIButton) {
        let valueWithDot = convertCommaToDot(result: result)
        result = String((Double(valueWithDot) ?? 0) * -1)
        currentValue = (Double(valueWithDot) ?? 0) * -1
        let valueWithComma = convertDotToComma(result: result)
        let clearValue = clarify(result: valueWithComma)
        result = clearValue
        resultLabel.text = result
    }
    
    func convertCommaToDot(result : String) -> String {
        var updated : String = String(currentValue)
        if result.contains(",") {
            updated = result.replacingOccurrences(of: ",", with: ".")
        }
        return updated
    }
    
    func convertDotToComma(result : String) -> String {
        var updated : String = String(currentValue)
        if result.contains(".") {
            updated = result.replacingOccurrences(of: ".", with: ",")
        }
        return updated
    }
    
    func clarify(result: String) -> String {
        let parts = result.components(separatedBy: ",")
        if parts.count > 1 && Int(parts[1]) == 0{
            return parts[0]
        }
        else {
            return result
        }
    }
}

