
library(shiny)

# Module UI
treatmentUI <- function(id, section_name) {
  
  ns <- NS(id)
  
  tagList(
    
    h3(section_name),
    
    selectInput(
      ns("treatment"),
      "Select treatment:",
      choices = c("All", "Drug A", "Placebo")
    ),
    
    textOutput(ns("selection"))
    
  )
}

# Module Server
treatmentServer <- function(id) {
  
  moduleServer(id, function(input, output, session) {
    
    output$selection <- renderText({
      
      paste("Your selection:", input$treatment)
      
    })
    
  })
}

# Main UI
ui <- fluidPage(
  
  titlePanel("Independent Module Instances"),
  
  tabsetPanel(
    
    tabPanel(
      "Demographics",
      treatmentUI("demographics", "Demographics Treatment")
    ),
    
    tabPanel(
      "Safety",
      treatmentUI("safety", "Safety Treatment")
    )
    
  )
  
)

# Main Server
server <- function(input, output, session) {
  
  treatmentServer("demographics")
  
  treatmentServer("safety")
  
}

shinyApp(ui, server)