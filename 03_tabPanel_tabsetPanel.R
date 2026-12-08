
# ============================================================
# PROJECT: R Shiny Learning Programme
# TOPIC: tabPanel() and tabsetPanel()
# DESCRIPTION: Creating tabbed clinical trial interfaces
# ============================================================

library(shiny)

ui <- fluidPage(
  
  titlePanel("Clinical Trials Analytics Dashboard"),
  
  tabsetPanel(
    
    tabPanel(
      title = "Demographics",
      
      h3("Demographics Analysis"),
      
      p("Explore subject demographic characteristics."),
      
      tableOutput("demo_table")
    ),
    
    tabPanel(
      title = "Safety",
      
      h3("Safety Analysis"),
      
      p("Explore treatment-emergent adverse events."),
      
      plotOutput("safety_plot")
    ),
    
    tabPanel(
      title = "Laboratory",
      
      h3("Laboratory Analysis"),
      
      p("Explore laboratory parameters.")
    ),
    
    tabPanel(
      title = "Efficacy",
      
      h3("Efficacy Analysis"),
      
      p("Explore clinical efficacy endpoints.")
    )
    
  )
)

server <- function(input, output, session) {
  
  output$demo_table <- renderTable({
    data.frame(
      Characteristic = c("Male", "Female"),
      Subjects = c(120, 130)
    )
  })
  
  output$safety_plot <- renderPlot({
    barplot(
      c(20, 35, 15),
      names.arg = c("Treatment A", "Treatment B", "Placebo"),
      main = "Adverse Events by Treatment"
    )
  })
  
}

shinyApp(ui, server)
