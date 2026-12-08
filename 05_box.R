
# ============================================================
# PROJECT: R Shiny Learning Programme
# TOPIC: box()
# DESCRIPTION: Organizing dashboard content into boxes
# APPLICATION: Clinical Trials Analytics Dashboard
# ============================================================

library(shiny)
library(shinydashboard)

ui <- dashboardPage(
  
  dashboardHeader(title = "Clinical Trials Dashboard"),
  
  dashboardSidebar(),
  
  dashboardBody(
    
    fluidRow(
      
      box(
        title = "Demographics Analysis",
        status = "primary",
        solidHeader = TRUE,
        width = 6,
        collapsible= TRUE,
        
        plotOutput("age_plot")
      ),
      
      box(
        title = "Safety Analysis",
        status = "danger",
        solidHeader = TRUE,
        width = 6,
        collapsible = TRUE,
        
        plotOutput("ae_plot")
      )
      
    ),
    
    fluidRow(
      
      box(
        title = "Study Information",
        status = "success",
        width = 12,
        collapsible = TRUE,
        
        tableOutput("study_table")
      )
      
    )
    
  )
  
)

server <- function(input, output, session) {
  
  output$age_plot <- renderPlot({
    hist(
      rnorm(250, mean = 55, sd = 12),
      main = "Age Distribution",
      xlab = "Age"
    )
  })
  
  output$ae_plot <- renderPlot({
    barplot(
      c(25, 40, 15),
      names.arg = c("Mild", "Moderate", "Severe"),
      main = "Adverse Events by Severity"
    )
  })
  
  output$study_table <- renderTable({
    data.frame(
      Study = "ABC001",
      Phase = "III",
      Subjects = 250
    )
  })
  
}

shinyApp(ui, server)
