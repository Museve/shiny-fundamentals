library(shiny)

# MODULE 1: UI
selectorUI <- function(id) {
  
  ns <- NS(id)
  
  selectInput(
    inputId = ns("treatment"),
    label = "Select treatment:",
    choices = c("All", "Drug A", "Placebo")
  )
}

# MODULE 1: SERVER
selectorServer <- function(id) {
  
  moduleServer(id, function(input, output, session) {
    
    selected_treatment <- reactive({
      input$treatment
    })
    
    return(selected_treatment)
    
  })
}

# MAIN UI
ui <- fluidPage(
  
  titlePanel("Treatment Selector"),
  
  selectorUI("treatment_selector"),
  
  textOutput("selection_display")
  
)

# MAIN SERVER
server <- function(input, output, session) {
  
  selected <- selectorServer("treatment_selector")
  
  output$selection_display <- renderText({
    
    paste("Selected treatment:", selected())
    
  })
  
}

shinyApp(ui, server)