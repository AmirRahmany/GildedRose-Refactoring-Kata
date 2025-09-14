Feature: Update normal item values
  In order to correctly manage normal items in the inventory
  As an innkeeper
  I want the system to automatically decrease both the sell-in date and quality of normal items each day

  Scenario: Normal item decreases in quality and sellIn after one day
    Given the following item:
      | name       | sellIn | quality |
      | normalItem | 25     | 40      |
    When a day passes
    Then the item should have the following values:
      | name       | sellIn | quality |
      | normalItem | 24     | 39      |

  Scenario: Normal item quality decreases twice as fast after sell-by date
    Given  the following item:
      | name       | sellIn | quality |
      | normalItem | 0      | 10      |
    When a day passes
    Then the item should have the following values:
      | name       | sellIn | quality |
      | normalItem | -1     | 8       |

  Scenario: Normal item quality never goes below 0
    Given  the following item:
      | name       | sellIn | quality |
      | normalItem | 5      | 10      |
    When 10 days passes
    Then the item should have the following values:
      | name       | sellIn | quality |
      | normalItem | -5     | 0       |

