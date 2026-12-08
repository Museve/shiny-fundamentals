library(shiny)

ui <- fluidPage(
  
  titlePanel("Clinical Trials Dashboard"),
  
  selectInput(
    "analysis",
    "Select Analysis",
    choices = c(
      "Demographics",
      "Safety",
      "Efficacy"
    )
  ),
  
  uiOutput("dynamic_filter")
  
)

server <- function(input, output, session) {
  
  output$dynamic_filter <- renderUI({
    
    if (input$analysis == "Demographics") {
      
      tagList(
        
        selectInput(
          "age_group",
          "Age Group",
          choices = c("All", "18-40", "Above 40")
        ),
        
        selectInput(
          "sex",
          "Sex",
          choices = c("All", "Male", "Female")
        )
        
      )
      
    } else if (input$analysis == "Safety") {
      
      tagList(
        
        selectInput(
          "severity",
          "AE Severity",
          choices = c("All", "Mild", "Moderate", "Severe")
        ),
        
        selectInput(
          "seriousness",
          "Seriousness",
          choices = c("All", "Serious", "Non-serious")
        )
        
      )
      
    } else {
      
      tagList(
        
        selectInput(
          "endpoint",
          "Endpoint",
          choices = c("ORR", "DCR", "PFS")
        ),
        
        selectInput(
          "visit",
          "Visit",
          choices = c("Week 4", "Week 8", "Week 12")
        )
        
      )
      
    }
    
  })
  
}

shinyApp(ui, server)