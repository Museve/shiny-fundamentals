
library(shiny)
library(dplyr)

# Sample clinical trial dataset
adsl <- data.frame(
  USUBJID = sprintf("SUBJ%03d", 1:10),
  TRT01A = c(
    rep("Drug A", 5),
    rep("Placebo", 5)
  ),
  AGE = c(34, 45, 51, 29, 60, 42, 38, 55, 47, 33)
)

# -----------------------------e
# 1. Reusable module UI
# -----------------------------

treatmentUI <- function(id, title) {
  
  ns <- NS(id)
  
  tagList(
    h3(title),
    
    selectInput(
      inputId = ns("treatment"),
      label = "Select Treatment:",
      choices = c("All", unique(adsl$TRT01A))
    ),
    
    tableOutput(ns("subject_table")),
    
    textOutput(ns("subject_count"))
  )
}

# -----------------------------
# 2. Reusable module Server
# -----------------------------

treatmentServer <- function(id, data) {
  
  moduleServer(id, function(input, output, session) {
    
    filtered_data <- reactive({
      
      dataset <- data()
      
      if (input$treatment != "All") {
        dataset <- dataset %>%
          filter(TRT01A == input$treatment)
      }
      
      dataset
    })
    
    output$subject_table <- renderTable({
      filtered_data()
    })
    
    output$subject_count <- renderText({
      paste("Number of subjects:", nrow(filtered_data()))
    })
    
    return(filtered_data)
  })
}

# -----------------------------
# 3. Main UI
# -----------------------------

ui <- fluidPage(
  
  titlePanel("Clinical Trials Dashboard"),
  
  tabsetPanel(
    
    tabPanel(
      "Demographics",
      treatmentUI("demographics", "Demographics Treatment Filter")
    ),
    
    tabPanel(
      "Safety",
      treatmentUI("safety", "Safety Treatment Filter")
    )
  )
)

# -----------------------------
# 4. Main Server
# -----------------------------

server <- function(input, output, session) {
  
  adsl_data <- reactive({
    adsl
  })
  
  demographics_data <- treatmentServer(
    "demographics",
    data = adsl_data
  )
  
  safety_data <- treatmentServer(
    "safety",
    data = adsl_data
  )
}

shinyApp(ui, server)
