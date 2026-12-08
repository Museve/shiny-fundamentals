
library(shiny)
library(dplyr)

# Sample ADSL dataset
adsl <- data.frame(
  USUBJID = sprintf("SUBJ%03d", 1:10),
  TRT01A = c(rep("Drug A", 5), rep("Placebo", 5)),
  AGE = c(34, 45, 51, 29, 60, 42, 38, 55, 47, 33)
)

# 1. Module UI
demographicsUI <- function(id) {
  
  ns <- NS(id)
  
  tagList(
    
    selectInput(
      ns("treatment"),
      "Select treatment:",
      choices = c("All", "Drug A", "Placebo")
    ),
    
    h4("Module outputs"),
    
    textOutput(ns("subject_count")),
    textOutput(ns("mean_age")),
    tableOutput(ns("subject_table"))
    
  )
}

# 2. Module Server
demographicsServer <- function(id, data) {
  
  moduleServer(id, function(input, output, session) {
    
    # Filter the reactive dataset
    filtered_data <- reactive({
      
      dataset <- data()
      
      if (input$treatment != "All") {
        
        dataset <- dataset %>%
          filter(TRT01A == input$treatment)
        
      }
      
      dataset
      
    })
    
    # Number of subjects
    output$subject_count <- renderText({
      
      paste(
        "Number of subjects:",
        nrow(filtered_data())
      )
      
    })
    
    # Mean age
    output$mean_age <- renderText({
      
      paste(
        "Mean age:",
        round(mean(filtered_data()$AGE), 1)
      )
      
    })
    
    # Subject table
    output$subject_table <- renderTable({
      
      filtered_data()
      
    })
    
    # Return filtered reactive data
    return(filtered_data)
    
  })
}

# 3. Main UI
ui <- fluidPage(
  
  titlePanel("Clinical Demographics Module"),
  
  demographicsUI("demographics")
  
)

# 4. Main Server
server <- function(input, output, session) {
  
  adsl_data <- reactive({
    adsl
  })
  
  # Receive returned reactive dataset
  filtered_adsl <- demographicsServer(
    "demographics",
    data = adsl_data
  )
  
  # Use returned data in main server
  output$overall_age <- renderText({
    
    paste(
      "Main server - Mean age:",
      round(mean(filtered_adsl()$AGE), 1)
    )
    
  })
  
  output$overall_subjects <- renderText({
    
    paste(
      "Main server - Subjects:",
      nrow(filtered_adsl())
    )
    
  })
  
}

# Add main-server outputs to UI
ui <- fluidPage(
  
  titlePanel("Clinical Demographics Module"),
  
  demographicsUI("demographics"),
  
  h3("Outputs from the main server"),
  
  textOutput("overall_age"),
  textOutput("overall_subjects")
  
)

shinyApp(ui, server)