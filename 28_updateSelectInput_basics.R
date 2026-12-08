
library(shiny)

ui <- fluidPage(
  
  titlePanel("Updating Dropdown Choices"),
  
  selectInput(
    "domain",
    "Select domain:",
    choices = c("Demographics", "Safety")
  ),
  
  selectInput(
    "variable",
    "Select variable:",
    choices = c("AGE", "SEX", "RACE")
  )
  
)

server <- function(input, output, session) {
  
  observeEvent(input$domain, {
    
    if (input$domain == "Demographics") {
      
      updateSelectInput(
        session,
        "variable",
        choices = c("AGE", "SEX", "RACE")
      )
      
    } else {
      
      updateSelectInput(
        session,
        "variable",
        choices = c("AEDECOD", "AESER", "AETOXGR")
      )
      
    }
    
  }, ignoreInit = FALSE)
  
}

shinyApp(ui, server)
