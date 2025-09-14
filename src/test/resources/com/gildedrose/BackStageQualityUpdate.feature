Feature: Backstage passes quality update
  In order to correctly update item quality before a concert
  As an innkeeper
  I want Backstage passes to increase in quality as the concert approaches
  And drop to zero after the concert

  Scenario: Backstage passes increase in quality as SellIn decreases
    Given the following item:
      | name                                      | sellIn | quality |
      | Backstage passes to a TAFKAL80ETC concert | 15     | 20      |
    When a day passes
    Then the item should have the following values:
      | name                                      | sellIn | quality |
      | Backstage passes to a TAFKAL80ETC concert | 14     | 21      |

  Scenario: Backstage passes increase in quality by 2 when 10 days or less
    Given the following item:
      | name                                      | sellIn | quality |
      | Backstage passes to a TAFKAL80ETC concert | 10     | 20      |

    When a day passes
    Then the item should have the following values:
      | name                                      | sellIn | quality |
      | Backstage passes to a TAFKAL80ETC concert | 9      | 22      |

  Scenario: Backstage passes increase in quality by 3 when 5 days or less
    Given the following item:
      | name                                      | sellIn | quality |
      | Backstage passes to a TAFKAL80ETC concert | 5      | 20      |
    When a day passes
    Then the item should have the following values:
      | name                                      | sellIn | quality |
      | Backstage passes to a TAFKAL80ETC concert | 4      | 23      |

  Scenario: Backstage passes drop to 0 after the concert
    Given the following item:
      | name                                      | sellIn | quality |
      | Backstage passes to a TAFKAL80ETC concert | 0      | 20      |
    When a day passes
    Then the item should have the following values:
      | name                                      | sellIn | quality |
      | Backstage passes to a TAFKAL80ETC concert | -1     | 0       |