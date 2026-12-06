library(shiny)
library(diversedata)
library(ggplot2)
library(dplyr)

data("hcmst", package = "diversedata")

ui <- fluidPage(
    titlePanel("Love in Lockdown: How Relationships Changed During the Pandemic"),
    h4("About this app"),
    p("This app explores how romantic relationships changed during the COVID-19 pandemic,
       using data from the How Couples Meet and Stay Together (HCMST) study."),
    p("You can filter respondents by their minimum age, minimum number
       of children, how their income changed during the pandemic, and whether they are married."),
    p("The bar chart shows how many people in each relationship group reported that their
       relationship was 'worse than before', 'better than before', or had 'no change' after the user filtered the data.
       The table breaks the group down by relationship quality, showing the number of respondents,
       their mean age, their median relationship duration, and the percentage of the group
       in each quality category. You can download the filtered data as a CSV file using the button below the table."),
    sidebarLayout(
        sidebarPanel(
            sliderInput("subject_age", "Select Minimum Age:",
                        min = min(hcmst$subject_age, na.rm = TRUE),
                        max = max(hcmst$subject_age, na.rm = TRUE),
                        value = min(hcmst$subject_age, na.rm = TRUE)),
            selectInput("children", "Minimum Number of Children:",
                        choices = c("Any", sort(unique(hcmst$children))),
                        selected = "Any"),
            selectInput(
                "income_change_during_pandemic",
                "Select Income Change:",
                choices = c(
                    "Much Worse" = "much_worse",
                    "Worse" = "worse",
                    "No Change" = "no_change",
                    "Better" = "better",
                    "Much Better" = "much_better"
                ),
                selected = "better"
            ),
            radioButtons("married", "Marriage Status",
                         choices = c("Married" = "married", "Not Married" = "not_married"),
                         selected = "not_married")
        ),
        mainPanel(
            plotOutput("relationship_plot"),
            br(), br(),
            tableOutput("relationship_table"),
            br(),
            downloadButton("download_data", "Download data")
        )
    )
)

server <- function(input, output, session) {
    filtered <- reactive({
        data <- hcmst %>%
            filter(
                subject_age >= input$subject_age,
                inc_change_during_pandemic == input$income_change_during_pandemic,
                married == input$married
            )

        if (input$children != "Any") {
            data <- data %>%
                filter(children >= as.numeric(input$children))
        }

        data
    })

    output$relationship_plot <- renderPlot({
        validate(need(nrow(filtered()) > 0,
                      "No match found for the plot. Try changing the filters."))

        ggplot(filtered(), aes(x = rel_change_during_pandemic)) +
            geom_bar(fill = "#4C72B0") +
            scale_x_discrete(
                limits = c("worse_than_before", "no_change", "better_than_before"),
                labels = c("Worse than before", "No change", "Better than before"))  +
            labs(
                title = "How Relationships Changed During the Pandemic",
                x = "Relationship Change",
                y = "Number of Respondents"
            )
    })

    output$relationship_table <- renderTable({
        validate(need(nrow(filtered()) > 0,
                      "No match found for the table. Try changing the filters."))

        filtered() %>%
        group_by(`Relationship quality` = relationship_quality) %>% 
            summarise(
                Respondents = n(),
                `Mean age` = round(mean(subject_age, na.rm = TRUE), 1),
                `Median relationship duration` = round(median(relationship_duration, na.rm = TRUE), 1)
            ) %>%
            mutate(`Percent (%)` = round(100 * Respondents / sum(Respondents), 1))})
    
    output$download_data <- downloadHandler(
        filename = "filtered_data.csv",
        content = function(file) {
            write.csv(filtered(), file, row.names = FALSE)
        }
    )
}

shinyApp(ui = ui, server = server)
