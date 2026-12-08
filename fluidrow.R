
# ============================================================
# PROJECT: R Shiny Learning Programme
# TOPIC: fluidRow() and column()
# DESCRIPTION: Understanding Bootstrap grid layouts in Shiny
# ============================================================

library(shiny)

ui <- fluidPage(
  
  titlePanel("Clinical Trials Dashboard"),
  
  fluidRow(
    
    column(
      width = 4,
      h3("Study Information"),
      p("Study ID: ABC001"),
      p("Phase: III")
    ),
    
    column(
      width = 4,
      h3("Treatment"),
      p("Treatment A"),
      p("Treatment B")
    ),
    
    column(
      width = 4,
      h3("Population"),
      p("Total subjects: 250")
    )
    
  ),
  
  fluidRow(
    
    column(
      width = 6,
      h3("Safety Analysis"),
      p("Adverse event summary")
    ),
    
    column(
      width = 6,
      h3("Efficacy Analysis"),
      p("Efficacy endpoint summary")
    )
    
  )
)

server <- function(input, output, session) {
  
}

shinyApp(ui, server)
