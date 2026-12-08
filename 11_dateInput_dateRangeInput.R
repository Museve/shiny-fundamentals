library(shiny)

ui <- fluidPage(
  
  titlePanel("Clinical Trial Date Selection"),
  
  dateInput(
    inputId = "study_date",
    label = "Select Study Date",
    value = Sys.Date(),
    format = "yyyy-mm-dd"
  ),
  
  textOutput("selected_date")
)

server <- function(input, output, session) {
  
  output$selected_date <- renderText({
    
    paste("Selected date:", input$study_date)
    
  })
  
}

shinyApp(ui, server)