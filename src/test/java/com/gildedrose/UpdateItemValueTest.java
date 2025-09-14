package com.gildedrose;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.DataTableType;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.junit.After;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import static org.assertj.core.api.Assertions.assertThat;

public class UpdateItemValueTest {

    private final List<Item> items;
    private GildedRose app;

    public UpdateItemValueTest() {
        this.items = new ArrayList<>();
    }

    @Given("the following item:")
    public void the_following_item(DataTable dataTable) {
        final List<Item> rows = dataTable.asList(Item.class);
        items.addAll(rows);
        final Item[] array = rows.toArray(Item[]::new);
        app = new GildedRose(array);
    }


    @When("a day passes")
    public void a_day_passes() {
        daysPasses(1);
    }

    @When("{int} days passes")
    public void days_passes(Integer numberOfDays) {
        daysPasses(numberOfDays);
    }

    @Then("the item should have the following values:")
    public void the_item_should_have_the_following_values(DataTable dataTable) {
        final List<Item> expectedItems = dataTable.asList(Item.class);
        assertThat(app.items).isNotEmpty();
        assertThat(app.items[0]).isEqualTo(expectedItems.get(0));
    }

    private void daysPasses(Integer numberOfDays) {
        for (int day = numberOfDays; day > 0; day--) {
            app.updateQuality();
        }
    }

    @After
    public void tearDown() throws Exception {
        items.clear();
    }

    @DataTableType
    public Item itemEntry(Map<String, String> entry) {
        return new Item(
                entry.get("name"),
                Integer.parseInt(entry.get("sellIn")),
                Integer.parseInt(entry.get("quality"))
        );
    }


}
