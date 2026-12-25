import UIKit

/// The list of recipes.
class HeaderTableViewController: UITableViewController {
    private let recipes = Recipe.all

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        recipes.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderCell", for: indexPath)
        (cell as? HeaderTableViewCell)?.headerText.text = recipes[indexPath.row].name
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let controller = storyboard?.instantiateViewController(withIdentifier: "ReadRecipeStoryboardID")
        guard let controller = controller as? ReadRecipeViewController else { return }
        controller.recipe = recipes[indexPath.row]
        show(controller, sender: self)
    }
}
