struct Recipe {
    let name: String
    /// The name of the photo in the asset catalog.
    let image: String
    let steps: [String]

    /// The steps as a numbered list.
    var instructions: String {
        steps.enumerated().map { "\($0.offset + 1). \($0.element)" }.joined(separator: "\n\n")
    }
}

extension Recipe {
    static let all = [
        Recipe(name: "Lentil soup (Mercimek çorbası)", image: "mercimekcorbasi", steps: [
            "Cook a large chopped onion in 3 tablespoons of oil. Add 1 tablespoon of flour and stir until it smells toasted.",
            "Add a carrot and a potato in large pieces, salt, pepper and 1.5 cups of washed red lentils.",
            "Pour in 6 cups of water and simmer for about 40 minutes, until the vegetables are soft.",
            "Blend the soup until it is smooth and cook it for 5 more minutes.",
            "Heat 2 tablespoons of butter with 3 tablespoons of oil and 1 teaspoon of red pepper for 2 minutes. Pour it over the soup and serve.",
        ]),
        Recipe(name: "Chicken skewers (Tavuk şiş)", image: "tavuksis", steps: [
            "Cut boneless chicken breast into large cubes. Slice peeled shallots into rings and a red pepper into small pieces.",
            "Mix olive oil, lemon juice, yogurt, ground coriander, black pepper and a bay leaf with the chicken.",
            "Leave the chicken in the marinade for at least 20 minutes.",
            "Thread chicken, shallot and pepper in turn onto wooden skewers.",
            "Cook the skewers on a very hot grill, turning them, until the chicken is cooked through. Serve hot.",
        ]),
        Recipe(name: "Bulgur pilaf (Bulgur pilavı)", image: "bulgurpilavi", steps: [
            "Finely chop an onion. Grate the tomatoes and the garlic.",
            "Melt butter with olive oil in a pot and cook the onion and the garlic.",
            "Stir in tomato paste, then the bulgur, and keep stirring for a few minutes.",
            "Add the tomatoes, salt and pepper, then the water. Cover and cook on medium heat for 10 to 15 minutes, until the water is gone.",
            "Let the pilaf rest for 20 minutes, stir it and serve.",
        ]),
        Recipe(name: "Yogurt drink (Ayran)", image: "ayran", steps: [
            "Put 2 cups of plain yogurt, 1 cup of cold water and half a teaspoon of salt in a deep bowl.",
            "Whisk until the drink is smooth and has foam on top. Add more water for a lighter ayran.",
            "Chill it and serve it cold.",
        ]),
        Recipe(name: "Shepherd's salad (Çoban salata)", image: "cobansalata", steps: [
            "Finely dice ripe tomatoes and cut peeled cucumbers to the same size.",
            "Halve green peppers, remove the seeds and slice them. Chop the onion and the parsley.",
            "Mix everything except the onion, move the salad to a serving plate and put the onion on top.",
            "Stir olive oil, lemon juice and salt together, pour it over the salad and serve right away.",
        ]),
        Recipe(name: "Cheese pastry in syrup (Künefe)", image: "kunefe", steps: [
            "Boil sugar and water into a syrup and let it cool.",
            "Pull shredded kadayif pastry apart on a wide tray and work soft butter into it. Split it into two equal parts.",
            "Mix soft butter with a little grape molasses and spread it over the pan. Press the first half of the pastry into the pan.",
            "Cover it with unsalted cheese, press the second half on top and spread the rest of the butter over it.",
            "Cook both sides over low heat until they are golden red.",
            "Pour the cold syrup over the hot künefe. Let it rest for a moment, slice it and serve it warm.",
        ]),
    ]
}
