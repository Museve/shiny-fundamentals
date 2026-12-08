adae <- data.frame(
  USUBJID = c(
    "SUBJ-1", "SUBJ-2", "SUBJ-2",
    "SUBJ-3", "SUBJ-4", "SUBJ-5"
  ),
  
  AEDECOD = c(
    "Headache", "Nausea", "Fatigue",
    "Vomiting", "Headache", "Rash"
  ),
  
  AESER = c("N", "N", "N", "Y", "N", "N")
)

adsl <- data.frame(
  USUBJID = paste0("SUBJ-", 1:6),
  AGE = c(25, 45, 55, 65, 35, 50),
  SEX = c("F", "M", "F", "M", "F", "M"),
  TRT01A = c(
    "Placebo", "Drug A", "Drug A",
    "Drug B", "Placebo", "Drug A"
  ),
  SAFFL = c("Y", "Y", "Y", "Y", "Y", "N")
)


library(shiny)
library(dplyr)

ui <- fluidPage(
  
  titlePanel("Clinical Trial Safety Explorer"),
  
  selectInput(
    "treatment",
    "Treatment arm:",
    choices = c("Placebo", "Drug A", "Drug B")
  ),
  
  numericInput(
    "min_age",
    "Minimum age:",
    value = 18
  ),
  
  actionButton("analyze", "Run Analysis"),
  
  h3("Selected Subjects"),
  tableOutput("subjects"),
  
  h3("Adverse Events"),
  tableOutput("adverse_events"),
  
  verbatimTextOutput("summary")
  
)

server <- function(input, output, session) {
  
  selected_adsl <- eventReactive(input$analyze, {
    
    adsl %>%
      filter(
        TRT01A == input$treatment,
        AGE >= input$min_age,
        SAFFL == "Y"
      )
    
  })
  
  selected_adae <- eventReactive(input$analyze, {
    
    adae %>%
      semi_join(
        selected_adsl(),
        by = "USUBJID"
      )
    
  })
  
  output$subjects <- renderTable({
    selected_adsl()
  })
  
  output$adverse_events <- renderTable({
    selected_adae()
  })
  
  output$summary <- renderText({
    
    paste(
      "Subjects:", nrow(selected_adsl()),
      "\nAdverse events:", nrow(selected_adae())
    )
    
  })
  
}

shinyApp(ui, server)