
library(shiny)
library(dplyr)

adsl <- data.frame(
  USUBJID = sprintf("SUBJ-%03d", 1:12),
  TRT01A = rep(c("Drug A", "Placebo"), each = 6),
  AGE = c(45, 52, 61, 39, 55, 48,
          59, 42, 64, 51, 47, 56),
  SEX = rep(c("M", "F"), 6)
)

ui <- fluidPage(
  
  titlePanel("Clinical Trial Subject Explorer"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      selectInput(
        "treatment",
        "Treatment Arm",
        choices = c("All", unique(adsl$TRT01A))
      ),
      
      selectizeInput(
        "subjects",
        "Select Subjects",
        choices = unique(adsl$USUBJID),
        multiple = TRUE
      )
    ),
    
    mainPanel(
      h3("Filtered Subjects"),
      tableOutput("subject_table"),
      verbatimTextOutput("subject_count")
    )
  )
)

server <- function(input, output, session) {
  
  filtered_data <- reactive({
    
    data <- adsl
    
    if (input$treatment != "All") {
      data <- data %>%
        filter(TRT01A == input$treatment)
    }
    
    if (length(input$subjects) > 0) {
      data <- data %>%
        filter(USUBJID %in% input$subjects)
    }
    
    data
  })
  
  output$subject_table <- renderTable({
    filtered_data()
  })
  
  output$subject_count <- renderText({
    paste("Number of subjects:", n_distinct(filtered_data()$USUBJID))
  })
  
}

shinyApp(ui, server)
