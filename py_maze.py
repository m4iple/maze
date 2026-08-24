import random

rooms = ("A silent void stretches endlessly around you.", "A dusty bank glows beneath a flickering chandelier.", "A cluttered workshop hums with unfinished machines.")
while input("Walk a direction (n, s, w, e): ") in "nswe": print(random.choice(rooms))