Feature: Aged Brie passes quality update
  In order to correctly update quality item
  As a innkeeper
  I want Aged Brie passes to increase in quality the older it gets

  Scenario: Quality of Aged Brie Increases Over Time
    Given the following item:
      | name      | sellIn | quality |
      | Aged Brie | 5      | 10      |
    When a day passes
    Then the item should have the following values:
      | name      | sellIn | quality |
      | Aged Brie | 4      | 11      |

  Scenario: Item Quality Cannot Exceed 50
    Given the following item:
      | name      | sellIn | quality |
      | Aged Brie | 5      | 40      |
    When 12 days passes
    Then the item should have the following values:
      | name      | sellIn | quality |
      | Aged Brie | -7     | 50      |