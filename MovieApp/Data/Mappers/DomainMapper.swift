//
//  DomainMapper.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

protocol DomainMapper {
    associatedtype EntityType
    func toDomain() -> EntityType
}

