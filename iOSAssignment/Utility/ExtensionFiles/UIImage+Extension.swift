//
//  UIImage+Extension.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 04/01/26.
//

import UIKit

extension UIImageView {
    func showImageWith(uri: String?, defaultImage: UIImage? = nil, completion: ((UIImage?) -> Void) = { _ in }) {
        let activityIndicator = UIActivityIndicatorView(style: .medium)
        activityIndicator.color = .lightGray
        activityIndicator.startAnimating()
        self.addSubview(activityIndicator)
        self.sendSubviewToBack(activityIndicator)
        
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.centerXAnchor.constraint(equalTo: self.centerXAnchor).isActive = true
        activityIndicator.centerYAnchor.constraint(equalTo: self.centerYAnchor).isActive = true
        
        guard let uriString = uri, let url = URL(string: uriString) else {
            self.image = defaultImage
            return
        }
        
        let cachePolicy = URLRequest.CachePolicy.returnCacheDataElseLoad
        let request = URLRequest.init(url: url, cachePolicy: cachePolicy,
                                      timeoutInterval: TimeInterval(60))
        
        DispatchQueue.global(qos: .background).async {
            let dataTask = URLSession.shared.dataTask(with: request) { (data, response, error) in
                DispatchQueue.main.async {
                    activityIndicator.stopAnimating()
                }
                
                if let _ = error {
                    DispatchQueue.main.async {
                        self.image = defaultImage
                    }
                    return
                }
                
                let httpResponse = response as? HTTPURLResponse
                guard (200..<300).contains(httpResponse?.statusCode ?? 400) else {
                    DispatchQueue.main.async {
                        self.image = defaultImage
                    }
                    return
                }
                
                guard let data = data else {
                    DispatchQueue.main.async {
                        self.image = defaultImage
                    }
                    return
                }
                
                let downloadImage = UIImage(data: data)
                DispatchQueue.main.async {
                    let image = downloadImage != nil ? downloadImage : defaultImage
                    self.image = image
                }
            }
            
            dataTask.resume()
        }
    }
}
