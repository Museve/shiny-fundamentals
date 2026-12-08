library(shiny)

ui <- fluidPage(
  
  titlePanel("Reactive Value Counter"),
  
  actionButton("add", "Add 1"),
  
  textOutput("counter_value")
  
)

server <- function(input, output, session) {
  
  counter <- reactiveVal(0)
  
  observeEvent(input$add, {
    
    counter(counter() + 1)
    
  })
  
  output$counter_value <- renderText({
    
    paste("Current count:", counter())
    
  })
  
}

shinyApp(ui, server)