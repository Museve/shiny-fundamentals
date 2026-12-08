ui <- fluidPage(
  
  titlePanel("Clinical Trials Analytics"),
  
  sidebarLayout(
    
    sidebarPanel(
      selectInput(
        "treatment",
        "Select Treatment:",
        choices = c("All", "Drug A", "Placebo")
      )
    ),
    
    mainPanel(
      h3("Subject Demographics"),
      tableOutput("demographics")
    )
  )
)