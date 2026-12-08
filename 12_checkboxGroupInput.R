
# ============================================================
# R SHINY LESSON 12
# checkboxGroupInput()
# Clinical Trials Dashboard
# ============================================================

library(shiny)
library(dplyr)

adsl <- data.frame(
  USUBJID = paste0("SUBJ-", 1:9),
  TRT01A = rep(
    c("Drug A", "Placebo", "Drug B"),
    each = 3
  ),
  AGE = c(35, 42, 51, 29, 46, 55, 38, 49, 61)
)

ui <- fluidPage(
  
  titlePanel("Clinical Trial Treatment Selection"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      checkboxGroupInput(
        inputId = "treatment_groups",
        label = "Select Treatment Groups",
        choices = c("Drug A", "Placebo", "Drug B"),
        selected = c("Drug A", "Placebo")
      )
      
    ),
    
    mainPanel(
      
      h3("Selected Treatment Groups"),
      verbatimTextOutput("selected_groups"),
      
      h3("Filtered Subjects"),
      tableOutput("subject_table"),
      
      h3("Number of Subjects"),
      textOutput("subject_count")
      
    )
  )
)

server <- function(input, output) {
  
  filtered_data <- reactive({
    
    req(input$treatment_groups)
    
    adsl %>%
      filter(TRT01A %in% input$treatment_groups)
    
  })
  
  output$selected_groups <- renderPrint({
    input$treatment_groups
  })
  
  output$subject_table <- renderTable({
    filtered_data()
  })
  
  output$subject_count <- renderText({
    nrow(filtered_data())
  })
  
}

shinyApp(ui = ui, server = server)
