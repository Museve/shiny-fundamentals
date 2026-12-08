
library(shiny)

ui <- fluidPage(
  
  titlePanel("Resetting Dependent Inputs"),
  
  selectInput(
    "domain",
    "Select domain:",
    choices = c("Demographics", "Safety")
  ),
  
  uiOutput("variable_ui"),
  
  uiOutput("value_ui")
  
)

server <- function(input, output, session) {
  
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
  
  output$value_ui <- renderUI({
    
    req(input$variable)
    
    choices <- switch(
      input$variable,
      SEX = c("Male", "Female"),
      RACE = c("White", "Black", "Asian"),
      AESER = c("Y", "N"),
      AETOXGR = c("Mild", "Moderate", "Severe")
    )
    
    selectInput(
      "analysis_value",
      "Select value:",
      choices = choices
    )
    
  })
  
  observeEvent(input$variable, {
    
    choices <- switch(
      input$variable,
      SEX = c("Male", "Female"),
      RACE = c("White", "Black", "Asian"),
      AESER = c("Y", "N"),
      AETOXGR = c("Mild", "Moderate", "Severe")
    )
    
    updateSelectInput(
      session,
      "analysis_value",
      choices = choices,
      selected = choices[1]
    )
    
  }, ignoreInit = TRUE)
  
}

shinyApp(ui, server)
