
library(shiny)

# 1. Module UI
treatmentUI <- function(id) {
  
  ns <- NS(id)
  
  tagList(
    
    selectInput(
      inputId = ns("treatment"),
      label = "Select treatment:",
      choices = c("Drug A", "Placebo")
    ),
    
    textOutput(ns("selected_treatment"))
  )
}

# 2. Module Server
treatmentServer <- function(id) {
  
  moduleServer(id, function(input, output, session) {
    
    output$selected_treatment <- renderText({
      
      paste("Selected treatment:", input$treatment)
      
    })
    
  })
}

# 3. Main UI
ui <- fluidPage(
  
  titlePanel("Basic Shiny Module"),
  
  treatmentUI("treatment_module")
  
)

# 4. Main Server
server <- function(input, output, session) {
  
  treatmentServer("treatment_module")
  
}

shinyApp(ui, server)