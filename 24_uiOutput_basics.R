
library(shiny)

ui <- fluidPage(
  
  titlePanel("Understanding uiOutput"),
  
  h3("Treatment Selection"),
  
  uiOutput("treatment_selector")
  
)

server <- function(input, output, session) {
  
  output$treatment_selector <- renderUI({
    
    selectInput(
      inputId = "treatment",
      label = "Select treatment:",
      choices = c("Placebo", "Drug A", "Drug B")
    )
    
  })
  
}

shinyApp(ui, server)
