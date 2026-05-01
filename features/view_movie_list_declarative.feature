Feature: View movie list after adding movies
  Scenario: View movie list in alphabetical order after adding movies
    Given the following movies exist:
      | title          | rating | release_date |
      | Zorro          | PG     | 2000-01-01   |
      | Apocalypse Now | R      | 1979-08-15   |
    When I sort the movie list by title
    Then I should see the movies in this order:
      | title          |
      | Apocalypse Now |
      | Zorro          |
