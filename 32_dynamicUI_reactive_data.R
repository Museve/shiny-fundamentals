
library(shiny)
library(dplyr)

ADSL <- data.frame(
  USUBJID = paste0("SUBJ-", 1:12),
  ARM = c(
    rep("Placebo", 4),
    rep("Drug A", 5),
    rep("Drug B", 3)
  ),
  AGE = c(34, 45, 56, 42, 38, 51, 62, 47, 55, 39, 44, 60)
)

ui <- fluidPage(
  
  titlePanel("Dynamic Clinical Trial UI"),
  
  uiOutput("treatment_ui"),
  
  tableOutput("subject_table")
  
)

server <- function(input, output, session) {
  
  available_treatments <- reactive({
    
    unique(ADSL$ARM)
    
  })
  
  output$treatment_ui <- renderUI({
    
    selectInput(
      inputId = "treatment",
      label = "Select treatment:",
      choices = available_treatments()
    )
    
  })
  
  filtered_data <- reactive({
    
    req(input$treatment)
    
    ADSL %>%
      filter(ARM == input$treatment)
    
  })
  
  output$subject_table <- renderTable({
    
    filtered_data()
    
  })
  
}

shinyApp(ui, server)