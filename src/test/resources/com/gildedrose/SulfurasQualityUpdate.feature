Feature: Sulfuras quality update
  In order to maintain legendary items correctly
  As a innkeeper
  I want Sulfuras to never decrease in quality or require selling

  Scenario: Sulfuras never change
    Given the following item:
      | name                       | sellIn | quality |
      | Sulfuras, Hand of Ragnaros | 5      | 10      |
    When 10 days passes
    Then the item should have the following values:
      | name                       | sellIn | quality |
      | Sulfuras, Hand of Ragnaros | 5      | 10      |