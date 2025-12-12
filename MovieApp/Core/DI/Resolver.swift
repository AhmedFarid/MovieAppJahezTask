//
//  Resolver.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation
import Swinject

class Resolver {
    static let shared = Resolver()
    private var container = Container()

    @MainActor func injectModules() {
        injectUtils()
        injectDataSources()
        injectRepositories()
        injectUseCases()
        injectViewModels()
    }

    func resolve<T>(_ type: T.Type) -> T {
        container.resolve(T.self)!
    }
}

extension Resolver {
    private func injectUtils() {
        container.register(NetworkManager.self) { _ in
            DefaultNetworkManager()
        }.inObjectScope(.container)

        container.register(RequestManager.self) { resolver in
            DefaultRequestManager(networkManger: resolver.resolve(NetworkManager.self)!)
        }.inObjectScope(.container)
    }
}

extension Resolver {
    private func injectDataSources() {
        container.register(MoviesDataSource.self) { resolver in
            DefaultMoviesDataSource(requestManger: resolver.resolve(RequestManager.self)!)
        }.inObjectScope(.container)
    }
}

extension Resolver {
    private func injectRepositories() {
        container.register(MoviesRepository.self) { resolver in
            DefaultMoviesRepository(moviesDataSource: resolver.resolve(MoviesDataSource.self)!)
        }.inObjectScope(.container)
    }
}

extension Resolver {
    private func injectUseCases() {
        container.register(GetMoviesUC.self) { resolver in
            DefaultMoviesUC(repository: resolver.resolve(MoviesRepository.self)!)
        }.inObjectScope(.container)
    }
}

extension Resolver {
    @MainActor
    private func injectViewModels() {
        container.register(HomeViewModel.self) { resolver in
            HomeViewModel(getMoviesUseCase: resolver.resolve(GetMoviesUC.self)!)
        }

        container.register(DetailsViewModel.self) { resolver in
            DetailsViewModel(getMoviesUseCase: resolver.resolve(GetMoviesUC.self)!)
        }
    }
}
