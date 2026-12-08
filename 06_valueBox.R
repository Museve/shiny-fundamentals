
# ============================================================
# PROJECT: R Shiny Learning Programme
# TOPIC: valueBox() and valueBoxOutput()
# DESCRIPTION: Dynamic clinical trial KPI indicators
# ============================================================

library(shiny)
library(shinydashboard)

# Example clinical trial dataset
adsl <- data.frame(
  USUBJID = paste0("SUBJ", 1:100),
  
  ARM = rep(
    c("Treatment A", "Treatment B"),
    each = 50
  ),
  
  SAFFL = "Y",
  
  EOSSTT = rep(
    c("COMPLETED", "DISCONTINUED"),
    times = c(85, 15)
  )
)

ui <- fluidPage(
  
  titlePanel("Clinical Trials KPI Dashboard"),
  
  fluidRow(
    
    valueBoxOutput("total_subjects"),
    
    valueBoxOutput("completed_subjects"),
    
    valueBoxOutput("discontinued_subjects")
    
  )
  
)

server <- function(input, output, session) {
  
  output$total_subjects <- renderValueBox({
    
    total <- nrow(adsl)
    
    valueBox(
      value = total,
      subtitle = "Total Subjects",
      icon = icon("users"),
      color = "purple"
    )
    
  })
   
  output$completed_subjects <- renderValueBox({
    
    completed <- sum(adsl$EOSSTT == "COMPLETED")
    
    valueBox(
      value = completed,
      subtitle = "Completed Subjects",
      icon = icon("check"),
      color = "teal"
    )
    
  })
  
  output$discontinued_subjects <- renderValueBox({
    
    discontinued <- sum(adsl$EOSSTT == "DISCONTINUED")
    
    valueBox(
      value = discontinued,
      subtitle = "Discontinued Subjects",
      icon = icon("warning"),
      color = "aqua"
    )
    
  })
  
}

shinyApp(ui, server)
