
# ============================================================
# R SHINY LESSON 11
# dateInput() and dateRangeInput()
# Clinical Trials Applications
# ============================================================

library(shiny)
library(dplyr)

# Example clinical-trial dataset
adsl <- data.frame(
  USUBJID = paste0("SUBJ-", 1:6),
  TRTSDT = as.Date(c(
    "2026-01-10",
    "2026-02-15",
    "2026-03-20",
    "2026-04-05",
    "2026-05-12",
    "2026-06-18"
  ))
)

ui <- fluidPage(
  
  titlePanel("Clinical Trial Date Filtering"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      dateInput(
        inputId = "study_date",
        label = "Select a Study Date",
        value = "2026-03-01"
      ),
      
      dateRangeInput(
        inputId = "date_range",
        label = "Select Treatment Start Date Range",
        start = "2026-01-01",
        end = "2026-06-30"
      )
      
    ),
    
    mainPanel(
      h3("Selected Date"),
      textOutput("selected_date"),
      
      h3("Filtered Subjects"),
      tableOutput("filtered_subjects")
      
    )
  )
)

server <- function(input, output) {
  
  output$selected_date <- renderText({
    input$study_date
  })
  
  filtered_data <- reactive({
    
    req(input$date_range)
    
    adsl %>%
      filter(
        TRTSDT >= input$date_range[1],
        TRTSDT <= input$date_range[2]
      )
    
  })
  
  output$filtered_subjects <- renderTable({
    filtered_data()
  })
  
}

shinyApp(ui = ui, server = server)
