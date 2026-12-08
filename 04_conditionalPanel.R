
# ============================================================
# PROJECT: R Shiny Learning Programme
# TOPIC: conditionalPanel()
# DESCRIPTION: Conditional display of UI components
# APPLICATION: Clinical Trials Dashboard
# ============================================================

library(shiny)

ui <- fluidPage(
  
  titlePanel("Clinical Trials Analytics Dashboard"),
  
  selectInput(
    inputId = "analysis",
    label = "Select Analysis Type",
    
    choices = c(
      "Demographics",
      "Safety",
      "Efficacy"
    )
  ),
  
  # Safety-specific controls
  conditionalPanel(
    
    condition = "input.analysis == 'Safety'",
    
    h3("Safety Analysis Filters"),
    
    selectInput(
      inputId = "severity",
      label = "AE Severity",
      
      choices = c(
        "Mild",
        "Moderate",
        "Severe"
      )
    )
    
  ),
  
  # Efficacy-specific controls
  conditionalPanel(
    
    condition = "input.analysis == 'Efficacy'",
    
    h3("Efficacy Analysis Filters"),
    
    selectInput(
      inputId = "endpoint",
      label = "Select Endpoint",
      
      choices = c(
        "ORR",
        "BOR",
        "PFS"
      )
    )
    
  )
  
)

server <- function(input, output, session) {
  
}

shinyApp(ui, server)
