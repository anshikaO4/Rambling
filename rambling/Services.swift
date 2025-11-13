import Foundation
class PincodeService {
    struct APIResponse: Codable {
        let PostOffice: [PostOffice]?
        let Status: String?
    }

    struct PostOffice: Codable {
        let Name: String?
        let Description: String?
        let BranchType: String?
        let DeliveryStatus: String?
        let Circle: String?
        let District: String?
        let Division: String?
        let Region: String?
        let State: String?
        let Country: String?
    }

    func fetchAddress(for pincode: String, completion: @escaping (Result<[PostOffice], Error>) -> Void) {
        let endpoint = "https://api.postalpincode.in/pincode/\(pincode)" // HTTPS endpoint
        guard let url = URL(string: endpoint) else { return }

        URLSession.shared.dataTask(with: url) { data, resp, err in
            if let err = err { completion(.failure(err)); return }
            guard let data = data else {
                completion(.failure(NSError(domain: "no data", code: 0)))
                return
            }

            do {
                // API returns an array of results
                let results = try JSONDecoder().decode([APIResponse].self, from: data)
                completion(.success(results.first?.PostOffice ?? []))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}

