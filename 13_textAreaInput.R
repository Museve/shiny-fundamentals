
# ============================================================
# R SHINY LESSON 14
# textAreaInput()
# Clinical Trial QC Review Comments
# ============================================================

library(shiny)

ui <- fluidPage(
  
  titlePanel("Clinical Trial Data QC Review"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      textAreaInput(
        inputId = "review_comment",
        label = "Enter QC Review Comments",
        value = "",
        placeholder = "Describe your QC findings...",
        rows = 6,
        width = "100%"
      ),
      
      actionButton(
        inputId = "submit_comment",
        label = "Submit Review"
      )
      
    ),
    
    mainPanel(
      
      h3("Submitted QC Review"),
      
      verbatimTextOutput("display_comment")
      
    )
  )
)

server <- function(input, output) {
  
  review_text <- eventReactive(input$submit_comment, {
    
    req(nzchar(trimws(input$review_comment)))
    
    input$review_comment
    
  })
  
  output$display_comment <- renderText({
    
    review_text()
    
  })
  
}

shinyApp(ui = ui, server = server)
