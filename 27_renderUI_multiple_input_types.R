
library(shiny)

ui <- fluidPage(
  
  titlePanel("Clinical Trials Dynamic Controls"),
  
  selectInput(
    inputId = "analysis",
    label = "Select analysis:",
    choices = c("Demographics", "Safety")
  ),
  
  uiOutput("dynamic_control"),
  
  verbatimTextOutput("selected_values")
  
)


server <- function(input, output, session) {
  
  output$dynamic_control <- renderUI({
    
    if (input$analysis == "Demographics") {
      
      sliderInput(
        inputId = "age",
        label = "Select age range:",
        min = 18,
        max = 90,
        value = c(30, 65)
      )
      
    } else {
      
      checkboxInput(
        inputId = "serious",
        label = "Show serious adverse events only",
        value = FALSE
      )
      
    }
    
  })
  
  output$selected_values <- renderPrint({
    
    if (input$analysis == "Demographics") {
      
      input$age
      
    } else {
      
      input$serious
      
    }
    
  })
  
}

shinyApp(ui, server)
