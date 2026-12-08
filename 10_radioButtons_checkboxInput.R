
library(shiny)
library(dplyr)

adsl <- data.frame(
  USUBJID = sprintf("SUBJ-%03d", 1:10),
  TRT01A = rep(c("Drug A", "Placebo"), each = 5),
  AGE = c(45, 52, 61, 39, 55, 48, 59, 42, 64, 51),
  HAS_AE = c(TRUE, TRUE, FALSE, TRUE, FALSE,
             TRUE, FALSE, TRUE, FALSE, FALSE)
)

ui <- fluidPage(
  
  titlePanel("Clinical Safety Dashboard"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      radioButtons(
        inputId = "treatment",
        label = "Select Treatment",
        choices = c("All", "Drug A", "Placebo"),
        selected = "All",
        inline = TRUE
      ),
      
      checkboxInput(
        inputId = "show_ae",
        label = "Show only subjects with AEs",
        value = FALSE
      )
    ),
    
    checkboxInput(
      inputId = "show_drug_a",
      label = "Show only Drug A subjects",
      value = FALSE
    )
    ),
    
    mainPanel(
      tableOutput("subjects"),
      verbatimTextOutput("count")
    )
  )


server <- function(input, output, session) {
  
  filtered_data <- reactive({
    
    data <- adsl
    
    if (input$treatment != "All") {
      data <- data %>%
        filter(TRT01A == input$treatment)
    }
    
    if (input$show_ae) {
      data <- data %>%
        filter(HAS_AE == TRUE)
    }
    
    
    if (input$show_drug_a) {
      data <- data %>%
        filter(TRT01A == "Drug A")
    }
    
    data
    
  })
  
  
  
  output$subjects <- renderTable({
    filtered_data()
  })
  
  output$count <- renderText({
    paste(
      "Number of subjects:",
      n_distinct(filtered_data()$USUBJID)
    )
  })
  
}

shinyApp(ui, server)
