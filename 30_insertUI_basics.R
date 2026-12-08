
library(shiny)

ui <- fluidPage(
  
  titlePanel("Dynamic UI: insertUI"),
  
  actionButton(
    "add",
    "Add Laboratory Variable"
  ),
  
  div(id = "variable_container")
  
)

server <- function(input, output, session) {
  
  counter <- reactiveVal(0)
  
  observeEvent(input$add, {
    
    counter(counter() + 1)
    
    insertUI(
      selector = "#variable_container",
      where = "beforeEnd",
      ui = selectInput(
        inputId = paste0("lab_variable_", counter()),
        label = paste("Laboratory Variable", counter()),
        choices = c("ALT", "AST", "Haemoglobin", "Creatinine")
      )
    )
    
    
  })
  
}

shinyApp(ui, server)
