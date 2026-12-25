import UIKit

/// One recipe: a photo and the steps, each in its own cell.
class ReadRecipeViewController: UIViewController, UITableViewDataSource {
    @IBOutlet weak var tableView: UITableView!

    var recipe: Recipe?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = recipe?.name
        navigationItem.largeTitleDisplayMode = .never
        tableView.dataSource = self
        tableView.allowsSelection = false
        // The cells get their height from their content.
        tableView.estimatedRowHeight = 220
        tableView.rowHeight = UITableView.automaticDimension
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        recipe == nil ? 0 : 2
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ReadRecipeImageCell", for: indexPath)
            (cell as? ReadRecipeImageTableViewCell)?.recipeImageView.image = recipe.flatMap { UIImage(named: $0.image) }
            return cell
        }
        let cell = tableView.dequeueReusableCell(withIdentifier: "ReadRecipeCell", for: indexPath)
        (cell as? ReadRecipeTableViewCell)?.cookReadRecipe.text = recipe?.instructions
        return cell
    }
}
