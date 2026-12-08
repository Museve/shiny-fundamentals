
library(shiny)
library(shinydashboard)
library(dplyr)

# ADSL-like dataset
adsl <- data.frame(
  USUBJID = sprintf("SUBJ-%03d", 1:10),
  TRT01A = rep(c("Drug A", "Placebo"), each = 5)
)

# ADAE-like dataset
adae <- data.frame(
  USUBJID = c(
    "SUBJ-001", "SUBJ-001",
    "SUBJ-002", "SUBJ-004",
    "SUBJ-006", "SUBJ-006",
    "SUBJ-008"
  ),
  AEDECOD = c(
    "Headache", "Nausea",
    "Fatigue", "Dizziness",
    "Headache", "Nausea",
    "Vomiting"
  )
)

ui <- dashboardPage(
  dashboardHeader(title = "Clinical Safety"),
  dashboardSidebar(),
  dashboardBody(
    fluidRow(
      infoBoxOutput("subjects_box",width = 6),
      infoBoxOutput("ae_box",width = 6)
    )
  )
)

server <- function(input, output, session) {
  
  output$subjects_box <- renderInfoBox({
    
    total_subjects <- n_distinct(adsl$USUBJID)
    
    infoBox(
      title = "Total Subjects",
      value = total_subjects,
      subtitle = "Safety Population",
      icon = icon("users"),
      color = "blue",
      fill = TRUE,
      width = NULL
    )
  })
  
  output$ae_box <- renderInfoBox({
    
    ae_subjects <- n_distinct(adae$USUBJID)
    
    infoBox(
      title = "Subjects with AEs",
      value = ae_subjects,
      subtitle = "At least one AE",
      icon = icon("warning"),
      color = "red",
      fill = TRUE,
      width =NULL
    )
  })
  
}

shinyApp(ui, server)
