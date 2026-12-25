# Turkish Recipes

[![CI](https://github.com/halilozel1903/YemekTarifleriApp/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/YemekTarifleriApp/actions/workflows/ci.yml)

![Turkish food](yemek.jpg)

An iPhone and iPad app with six classic Turkish recipes, written in Swift with UIKit. It shows how to use table views: a list, custom cells and rows that get their height from their content.

| Recipes | A recipe |
| :---: | :---: |
| <img src="docs/screenshots/recipes.png" width="220" alt="Recipes"> | <img src="docs/screenshots/recipe.png" width="220" alt="A recipe"> |

## How it works

- [`Recipe.swift`](YemekTarifiApp/YemekTarifiApp/Recipe.swift) has the recipes. To add one, add an entry there and its photo to the asset catalog.
- [`HeaderTableViewController.swift`](YemekTarifiApp/YemekTarifiApp/Header/HeaderTableViewController.swift) is the list.
- [`ReadRecipeViewController.swift`](YemekTarifiApp/YemekTarifiApp/Read%20Recipe/ReadRecipeViewController.swift) shows the photo and the steps in two kinds of cells.

## Build

Open `YemekTarifiApp/YemekTarifiApp.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.

## Support

If this project helps you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).
