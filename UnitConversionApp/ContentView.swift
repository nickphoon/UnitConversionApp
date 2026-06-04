//
//  ContentView.swift
//  UnitConversionApp
//
//  Created by Nicholas Phoon on 4/6/26.
//

import SwiftUI

struct ContentView: View {
    @State private var temperature = 0
    @State private var measurementInput = UnitTemperature.celsius
    @State private var measurementOutput = UnitTemperature.celsius
    let temperatureUnits: [UnitTemperature] = [.celsius, .fahrenheit, .kelvin]
    
    var convertedTemperature : Double {
        let temp = Measurement(value: Double(temperature), unit: measurementInput)
        let convertedTemp = temp.converted(to: measurementOutput)
        return convertedTemp.value
    }
    var body: some View {
        NavigationStack{
            Form{
                Section("Temperature"){
                    TextField("Temperature", value: $temperature, format: .number)
                        .keyboardType(.decimalPad)
                }
                Section("Measurement Input"){
                    Picker("Temperature Unit", selection: $measurementInput){
                        ForEach(temperatureUnits, id: \.self){ unit in
                            Text(unit.symbol)
                        }
                        
                    }.pickerStyle(.segmented)
                }
                
                Section("Measurement Output"){
                    Picker("Temperature Unit", selection: $measurementOutput){
                        ForEach(temperatureUnits, id: \.self){
                            Text($0.symbol)
                        }
                        
                    }.pickerStyle(.segmented)
                }
                
                Section("Converted Temperature"){
                    Text(convertedTemperature, format: .number.precision(.fractionLength(0...2)))
                }
                
            }
            .navigationTitle("Temperature Converter")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
