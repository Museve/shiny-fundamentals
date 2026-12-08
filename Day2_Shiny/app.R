
# ============================================================
# Project: Shiny Fundamentals
# Day 2: Shiny Reactivity and Event Handling
# Author: Statistical Programming Portfolio
# ============================================================

library(shiny)
library(here)

# UI
ui <- fluidPage(
  
  titlePanel("Day 2 - Shiny Fundamentals"),
  
  sidebarLayout(
    
    sidebarPanel(
      h4("Dataset Selection"),
      selectInput(
        inputId = "dataset",
        label = "Choose a dataset:",
        choices = c("mtcars", "iris", "airquality"),
        selected = "mtcars"
      ),
      
      actionButton(
        inputId = "load_data",
        label = "Load Dataset"
      )
    ),
    
    mainPanel(
      h3("Dataset Preview"),
      verbatimTextOutput("data_summary"),
      tableOutput("data_table")
    )
  )
)

# Server
server <- function(input, output, session) {
  
  selected_data <- eventReactive(input$load_data, {
    switch(
      input$dataset,
      "mtcars" = mtcars,
      "iris" = iris,
      "airquality" = airquality
    )
  })
  
  output$data_summary <- renderPrint({
    req(selected_data())
    summary(selected_data())
  })
  
  output$data_table <- renderTable({
    req(selected_data())
    head(selected_data())
  })
}

# Launch application
shinyApp(ui = ui, server = server)
#shiny::runApp(here::here("Day2_Shiny"))

