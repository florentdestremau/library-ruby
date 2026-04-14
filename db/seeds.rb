require "securerandom"

puts "Nettoyage de la base..."
Loan.delete_all
Book.delete_all
Member.delete_all

# --- 200 adhérents ---
puts "Création de 200 adhérents..."

first_names = %w[Alice Bob Charles Diane Emma Francois Gabrielle Hugo Isabelle Jules Karen Luc Marie Nicolas Olivia Pierre Quentin Rose Sylvie Thomas Ursula Victor Wendy Xavier Yvonne Zoe Andre Beatrice Cedric Delphine Edouard Fabienne Gilles Helene Ivan Julia Kevin Laura Mathieu Nadege Olivier Patricia Remi Sandra Thibault Ugo Valerie William Yanis Amandine Baptiste Clemence David Elodie Florian Gaelle Henri Ines Jerome Katia Lionel Manon Noe Ophelie Pascal Romain Sandrine Theo Victorine Willy]

last_names = %w[Martin Bernard Thomas Petit Robert Richard Durand Dubois Moreau Laurent Simon Michel Lefebvre Leroy Roux David Bertrand Morel Fournier Girard Bonnet Dupont Lambert Fontaine Rousseau Vincent Muller Faure Andre Mercier Blanc Guerin Boyer Garnier Chevalier Legrand Gauthier Garcia Perrin Robin Clement Morin Nicolas Henry Roussel Mathieu Gautier Masson Leblanc Adam Giraud Philippe Barbier Arnaud Lemaire Dupuis Colin Fernandez Renard Meyer Leclerc Noel Perrot Collin Rodrigues Blanchard Gilles Prevost Royer]

200.times do |i|
  first_name = first_names.sample
  last_name = last_names.sample
  Member.create!(
    first_name: first_name,
    last_name: last_name,
    email: "#{first_name.downcase}#{i}@example.com",
    phone: "0#{rand(1..9)}#{rand(10_000_000..99_999_999)}",
    address: "#{rand(1..200)} rue de la Paix, Paris",
    active: [ true, true, true, false ].sample,
    membership_number: "MBR-#{SecureRandom.alphanumeric(6).upcase}"
  )
end

puts "#{Member.count} adhérents créés."

# --- 500 livres ---
puts "Création de 500 livres..."

genres = %w[Roman Policier Science-Fiction Fantaisie Biographie Histoire Essai Poesie Jeunesse Classique Thriller Philosophie Sciences Voyage BD]

books_data = [
  [ "Le Rouge et le Noir", "Stendhal" ],
  [ "Madame Bovary", "Gustave Flaubert" ],
  [ "Les Miserables", "Victor Hugo" ],
  [ "Notre-Dame de Paris", "Victor Hugo" ],
  [ "Germinal", "Emile Zola" ],
  [ "L'Assommoir", "Emile Zola" ],
  [ "Au Bonheur des Dames", "Emile Zola" ],
  [ "Nana", "Emile Zola" ],
  [ "La Bete humaine", "Emile Zola" ],
  [ "Bel-Ami", "Guy de Maupassant" ],
  [ "Une vie", "Guy de Maupassant" ],
  [ "Le Pere Goriot", "Honore de Balzac" ],
  [ "Eugenie Grandet", "Honore de Balzac" ],
  [ "La Comedie humaine", "Honore de Balzac" ],
  [ "Candide", "Voltaire" ],
  [ "Zadig", "Voltaire" ],
  [ "Les Confessions", "Jean-Jacques Rousseau" ],
  [ "Du contrat social", "Jean-Jacques Rousseau" ],
  [ "Les Fleurs du mal", "Charles Baudelaire" ],
  [ "Poemes saturniens", "Paul Verlaine" ],
  [ "Illuminations", "Arthur Rimbaud" ],
  [ "Une saison en enfer", "Arthur Rimbaud" ],
  [ "A la recherche du temps perdu", "Marcel Proust" ],
  [ "L'Etranger", "Albert Camus" ],
  [ "La Peste", "Albert Camus" ],
  [ "Le Mythe de Sisyphe", "Albert Camus" ],
  [ "La Nausee", "Jean-Paul Sartre" ],
  [ "Huis clos", "Jean-Paul Sartre" ],
  [ "Les Mots", "Jean-Paul Sartre" ],
  [ "Le Deuxieme Sexe", "Simone de Beauvoir" ],
  [ "Le Grand Meaulnes", "Alain-Fournier" ],
  [ "Voyage au bout de la nuit", "Louis-Ferdinand Celine" ],
  [ "Mort a credit", "Louis-Ferdinand Celine" ],
  [ "La Condition humaine", "Andre Malraux" ],
  [ "L'Espoir", "Andre Malraux" ],
  [ "Vol de nuit", "Antoine de Saint-Exupery" ],
  [ "Terre des hommes", "Antoine de Saint-Exupery" ],
  [ "Le Petit Prince", "Antoine de Saint-Exupery" ],
  [ "Belle du Seigneur", "Albert Cohen" ],
  [ "La Jalousie", "Alain Robbe-Grillet" ],
  [ "Les Choses", "Georges Perec" ],
  [ "La Vie mode d'emploi", "Georges Perec" ],
  [ "Moderato Cantabile", "Marguerite Duras" ],
  [ "L'Amant", "Marguerite Duras" ],
  [ "Therese Desqueyroux", "Francois Mauriac" ],
  [ "Les Caves du Vatican", "Andre Gide" ],
  [ "La Porte etroite", "Andre Gide" ],
  [ "L'Immoraliste", "Andre Gide" ],
  [ "La Chartreuse de Parme", "Stendhal" ],
  [ "Les Liaisons dangereuses", "Pierre Choderlos de Laclos" ],
  [ "La Princesse de Cleves", "Madame de Lafayette" ],
  [ "Manon Lescaut", "Abbe Prevost" ],
  [ "Cyrano de Bergerac", "Edmond Rostand" ],
  [ "Tartuffe", "Moliere" ],
  [ "Le Misanthrope", "Moliere" ],
  [ "L'Avare", "Moliere" ],
  [ "Le Bourgeois gentilhomme", "Moliere" ],
  [ "Andromaque", "Jean Racine" ],
  [ "Phedre", "Jean Racine" ],
  [ "Le Cid", "Pierre Corneille" ],
  [ "Le Crime de l'Orient-Express", "Agatha Christie" ],
  [ "Dix petits negres", "Agatha Christie" ],
  [ "Le Chien des Baskerville", "Arthur Conan Doyle" ],
  [ "1984", "George Orwell" ],
  [ "La Ferme des animaux", "George Orwell" ],
  [ "Brave New World", "Aldous Huxley" ],
  [ "Fahrenheit 451", "Ray Bradbury" ],
  [ "Foundation", "Isaac Asimov" ],
  [ "Dune", "Frank Herbert" ],
  [ "Le Seigneur des anneaux", "J.R.R. Tolkien" ],
  [ "Le Hobbit", "J.R.R. Tolkien" ],
  [ "Harry Potter a l'ecole des sorciers", "J.K. Rowling" ],
  [ "Harry Potter et la Chambre des secrets", "J.K. Rowling" ],
  [ "Harry Potter et le Prisonnier d'Azkaban", "J.K. Rowling" ],
  [ "Harry Potter et la Coupe de feu", "J.K. Rowling" ],
  [ "Harry Potter et l'Ordre du Phenix", "J.K. Rowling" ],
  [ "Harry Potter et le Prince de sang-mele", "J.K. Rowling" ],
  [ "Harry Potter et les Reliques de la Mort", "J.K. Rowling" ],
  [ "Les Chroniques de Narnia", "C.S. Lewis" ],
  [ "Don Quichotte", "Miguel de Cervantes" ],
  [ "Les Aventures de Tom Sawyer", "Mark Twain" ],
  [ "Moby Dick", "Herman Melville" ],
  [ "Gatsby le Magnifique", "F. Scott Fitzgerald" ],
  [ "L'Adieu aux armes", "Ernest Hemingway" ],
  [ "Le Vieil Homme et la Mer", "Ernest Hemingway" ],
  [ "Les Raisins de la colere", "John Steinbeck" ],
  [ "A l'est d'Eden", "John Steinbeck" ],
  [ "Mrs Dalloway", "Virginia Woolf" ],
  [ "La Promenade au phare", "Virginia Woolf" ],
  [ "La Metamorphose", "Franz Kafka" ],
  [ "Le Proces", "Franz Kafka" ],
  [ "Le Chateau", "Franz Kafka" ],
  [ "Crime et Chatiment", "Fiodor Dostoievski" ],
  [ "L'Idiot", "Fiodor Dostoievski" ],
  [ "Les Freres Karamazov", "Fiodor Dostoievski" ],
  [ "Guerre et Paix", "Leon Tolstoi" ],
  [ "Anna Karenine", "Leon Tolstoi" ],
  [ "La Mort d'Ivan Ilitch", "Leon Tolstoi" ],
  [ "Le Maitre et Marguerite", "Mikhail Boulgakov" ],
  [ "Lolita", "Vladimir Nabokov" ],
  [ "La Montagne magique", "Thomas Mann" ],
  [ "Buddenbrooks", "Thomas Mann" ],
  [ "Steppenwolf", "Hermann Hesse" ],
  [ "Siddhartha", "Hermann Hesse" ],
  [ "L'Ecume des jours", "Boris Vian" ],
  [ "Zazie dans le metro", "Raymond Queneau" ],
  [ "La Gloire de mon pere", "Marcel Pagnol" ],
  [ "Le Chateau de ma mere", "Marcel Pagnol" ],
  [ "Manon des Sources", "Marcel Pagnol" ],
  [ "Jean de Florette", "Marcel Pagnol" ],
  [ "Les Cent Ans de solitude", "Gabriel Garcia Marquez" ],
  [ "L'Amour aux temps du cholera", "Gabriel Garcia Marquez" ],
  [ "Chronique d'une mort annoncee", "Gabriel Garcia Marquez" ],
  [ "La Maison aux esprits", "Isabel Allende" ],
  [ "L'Elegance du herisson", "Muriel Barbery" ],
  [ "Les Bienveillantes", "Jonathan Littell" ],
  [ "Suite francaise", "Irene Nemirovsky" ],
  [ "Le Monde d'hier", "Stefan Zweig" ],
  [ "Lettre d'une inconnue", "Stefan Zweig" ],
  [ "24 heures de la vie d'une femme", "Stefan Zweig" ],
  [ "Le Desert des Tartares", "Dino Buzzati" ],
  [ "Il Gattopardo", "Giuseppe Tomasi di Lampedusa" ],
  [ "Divine Comedie", "Dante Alighieri" ],
  [ "Decameron", "Giovanni Boccace" ],
  [ "Le Prince", "Nicolas Machiavel" ],
  [ "Faust", "Johann Wolfgang von Goethe" ],
  [ "Les Souffrances du jeune Werther", "Johann Wolfgang von Goethe" ],
  [ "Le Nom de la rose", "Umberto Eco" ],
  [ "Le Pendule de Foucault", "Umberto Eco" ],
  [ "Si c'est un homme", "Primo Levi" ],
  [ "La Tregue", "Primo Levi" ],
  [ "Le Systeme periodique", "Primo Levi" ],
  [ "L'Iliade", "Homere" ],
  [ "L'Odyssee", "Homere" ],
  [ "L'Eneide", "Virgile" ],
  [ "Les Metamorphoses", "Ovide" ],
  [ "La Republique", "Platon" ],
  [ "Le Banquet", "Platon" ],
  [ "L'Apologie de Socrate", "Platon" ],
  [ "La Politique", "Aristote" ],
  [ "L'Ethique a Nicomaque", "Aristote" ],
  [ "Antigone", "Sophocle" ],
  [ "Oedipe roi", "Sophocle" ],
  [ "Medee", "Euripide" ],
  [ "Les Pensees", "Blaise Pascal" ],
  [ "Discours de la methode", "Rene Descartes" ],
  [ "Critique de la raison pure", "Emmanuel Kant" ],
  [ "La Phenomenologie de l'Esprit", "Georg Hegel" ],
  [ "L'Etre et le Neant", "Jean-Paul Sartre" ],
  [ "L'Homme revolte", "Albert Camus" ],
  [ "Le Capital", "Karl Marx" ],
  [ "L'Origine des especes", "Charles Darwin" ],
  [ "Le Voyage au centre de la Terre", "Jules Verne" ],
  [ "Vingt mille lieues sous les mers", "Jules Verne" ],
  [ "Le Tour du monde en quatre-vingts jours", "Jules Verne" ],
  [ "De la Terre a la Lune", "Jules Verne" ],
  [ "L'Ile mysterieuse", "Jules Verne" ],
  [ "Les Enfants du capitaine Grant", "Jules Verne" ],
  [ "Michel Strogoff", "Jules Verne" ],
  [ "Bonjour tristesse", "Francoise Sagan" ],
  [ "Un certain sourire", "Francoise Sagan" ],
  [ "Aimez-vous Brahms", "Francoise Sagan" ],
  [ "La Chamade", "Francoise Sagan" ],
  [ "Les Mandarins", "Simone de Beauvoir" ],
  [ "L'Invitee", "Simone de Beauvoir" ],
  [ "Les Fleurs bleues", "Raymond Queneau" ],
  [ "Exercices de style", "Raymond Queneau" ],
  [ "Gargantua", "Francois Rabelais" ],
  [ "Pantagruel", "Francois Rabelais" ],
  [ "Les Fables", "Jean de La Fontaine" ],
  [ "Les Caracteres", "Jean de La Bruyere" ],
  [ "Maximes", "Francois de La Rochefoucauld" ],
  [ "Les Gommes", "Alain Robbe-Grillet" ],
  [ "La Modification", "Michel Butor" ],
  [ "Nadja", "Andre Breton" ],
  [ "Aurelien", "Louis Aragon" ],
  [ "Le Rapport de Brodeck", "Philippe Claudel" ],
  [ "Les Ames grises", "Philippe Claudel" ],
  [ "La Petite Fille de Monsieur Linh", "Philippe Claudel" ],
  [ "L'Usage du monde", "Nicolas Bouvier" ],
  [ "W ou le Souvenir d'enfance", "Georges Perec" ],
  [ "Moravagine", "Blaise Cendrars" ],
  [ "Therese et Isabelle", "Violette Leduc" ],
  [ "Le Roman de la momie", "Theophile Gautier" ],
  [ "Capitaine Fracasse", "Theophile Gautier" ],
  [ "Salammbo", "Gustave Flaubert" ],
  [ "L'Education sentimentale", "Gustave Flaubert" ],
  [ "Les Trois Contes", "Gustave Flaubert" ],
  [ "Tartarin de Tarascon", "Alphonse Daudet" ],
  [ "Le Petit Chose", "Alphonse Daudet" ],
  [ "Les Lettres de mon moulin", "Alphonse Daudet" ],
  [ "Contes du lundi", "Alphonse Daudet" ],
  [ "Pierre et Jean", "Guy de Maupassant" ],
  [ "Boule de suif", "Guy de Maupassant" ],
  [ "Le Horla", "Guy de Maupassant" ],
  [ "La Parure et autres nouvelles", "Guy de Maupassant" ],
  [ "Les Brigands", "Friedrich Schiller" ],
  [ "Guillaume Tell", "Friedrich Schiller" ],
  [ "Marie Stuart", "Friedrich Schiller" ],
  [ "Contes des Freres Grimm", "Grimm" ],
  [ "Contes d'Andersen", "Andersen" ],
  [ "La Chartreuse de Parme Tome 2", "Stendhal" ],
  [ "Les Liaisons dangereuses Tome 2", "Pierre Choderlos de Laclos" ],
  [ "Oblomov", "Ivan Gontcharov" ],
  [ "Peres et fils", "Ivan Tourgueniev" ],
  [ "Le Don paisible", "Mikhail Cholokhov" ],
  [ "L'Archipel du Goulag", "Alexandre Soljenitsyne" ],
  [ "Une journee d'Ivan Denissovitch", "Alexandre Soljenitsyne" ],
  [ "Salambo", "Gustave Flaubert" ],
  [ "La Gloire de mon pere Tome 2", "Marcel Pagnol" ]
]

publishers = %w[Gallimard Seuil Grasset Flammarion Fayard Albin\ Michel Stock Actes\ Sud Minuit Plon Laffont Folio LGF Pocket]

books_data.first(500).each_with_index do |(title, author), i|
  isbn = "978#{format('%010d', i + 1)}"
  Book.create!(
    title: title,
    author: author,
    isbn: isbn,
    genre: genres.sample,
    publisher: publishers.sample,
    year: rand(1800..2024),
    description: "Un ouvrage de reference.",
    available: true
  )
end

# Combler jusqu'a 500
(Book.count..499).each do |i|
  isbn = "978#{format('%010d', 10_000 + i)}"
  Book.create!(
    title: "Roman #{i + 1}",
    author: "Auteur #{i + 1}",
    isbn: isbn,
    genre: genres.sample,
    publisher: publishers.sample,
    year: rand(1900..2024),
    description: "Description du roman #{i + 1}.",
    available: true
  )
end

puts "#{Book.count} livres crees."

# --- Emprunts ---
puts "Creation d'emprunts..."

active_members = Member.where(active: true).to_a
sampled_books = Book.all.to_a.sample(100)

sampled_books.each do |book|
  member = active_members.sample
  borrowed_at = rand(1..90).days.ago.to_date
  due_date = borrowed_at + 21.days
  returned = [ true, false, false ].sample

  Loan.create!(
    member: member,
    book: book,
    borrowed_at: borrowed_at,
    due_date: due_date,
    returned_at: returned ? (borrowed_at + rand(1..20).days) : nil
  )
  book.update!(available: returned)
end

puts "#{Loan.count} emprunts crees."
puts "Termine !"
