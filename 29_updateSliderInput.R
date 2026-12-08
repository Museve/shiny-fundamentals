
library(shiny)

ui <- fluidPage(
  
  titlePanel("Dynamic Age Filter"),
  
  selectInput(
    "treatment",
    "Select treatment:",
    choices = c("Placebo", "Drug A", "Drug B")
  ),
  
  sliderInput(
    "age",
    "Select age range:",
    min = 18,
    max = 90,
    value = c(30, 65)
  ),
  
  verbatimTextOutput("selected_age")
  
)

server <- function(input, output, session) {
  
  observeEvent(input$treatment, {
    
    if (input$treatment == "Placebo") {
      
      updateSliderInput(
        session,
        "age",
        min = 18,
        max = 75,
        value = c(30, 60)
      )
      
    } else if (input$treatment == "Drug A") {
      
      updateSliderInput( 
        session,
        "age",
        min = 20,
        max = 85,
        value = c(35, 65)
      )
      
    } else {
      
      updateSliderInput(
        session,
        "age",
        min = 25,
        max = 90,
        value = c(40, 70)
      )
      
    }
    
  })
  
  output$selected_age <- renderPrint({
    input$age
  })
  
}

shinyApp(ui, server)
