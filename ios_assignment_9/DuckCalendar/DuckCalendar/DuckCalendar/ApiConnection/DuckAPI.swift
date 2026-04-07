//
//  duck_api.swift
//  DuckCalendar
//

import Foundation

class DuckAPI {
    func fetch_duck(completion: @escaping (Duck?) -> Void) {
        let url_string = "https://random-d.uk/api/random"

        guard let url = URL(string: url_string) else {
            print("bad url: \(url_string)")
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("network error: \(error)")
                completion(nil)
                return
            }

            guard let data = data else {
                print("no data came retrieved")
                completion(nil)
                return
            }

            do {
                let duck = try JSONDecoder().decode(Duck.self, from: data)
                DispatchQueue.main.async {
                    completion(duck)
                }
            } catch {
                print("duck decodation failed: \(error)")
                completion(nil)
            }
        }.resume()
    }
}
