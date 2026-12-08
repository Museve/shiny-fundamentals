
library(shiny)

ui <- fluidPage(
  
  titlePanel("Clinical Trials: Dependent Inputs"),
  
  selectInput(
    "domain",
    "Select domain:",
    choices = c("Demographics", "Safety")
  ),
  
  uiOutput("variable_ui"),
  
  uiOutput("value_ui"),
  
  verbatimTextOutput("selections")
  
)

server <- function(input, output, session) {
  
  # Generate variable choices
  output$variable_ui <- renderUI({
    
    if (input$domain == "Demographics") {
      
      choices <- c("SEX", "RACE")
      
    } else {
      
      choices <- c("AESER", "AETOXGR")
      
    }
    
    selectInput(
      "variable",
      "Select variable:",
      choices = choices
    )
    
  })
  
  # Generate value choices
  output$value_ui <- renderUI({
    
    req(input$variable)
    
    if (input$variable == "SEX") {
      
      choices <- c("Male", "Female")
      
    } else if (input$variable == "RACE") {
      
      choices <- c("White", "Black", "Asian")
      
    } else if (input$variable == "AESER") {
      
      choices <- c("Y", "N")
      
    } else {
      
      choices <- c("Mild", "Moderate", "Severe")
      
    }
    
    selectInput(
      "analysis_value",
      "Select value:",
      choices = choices
    )
    
  })
  
  # Display selections
  output$selections <- renderPrint({
    
    req(input$variable, input$analysis_value)
    
    list(
      Domain = input$domain,
      Variable = input$variable,
      Value = input$analysis_value
    )
    
  })
  
}

shinyApp(ui, server)
