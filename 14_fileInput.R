
# ============================================================
# R SHINY LESSON 15
# fileInput()
# Clinical Trial Dataset Upload
# ============================================================

library(shiny)
library(dplyr)

ui <- fluidPage(
  
  titlePanel("Clinical Trial Dataset Upload"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      fileInput(
        inputId = "dataset",
        label = "Upload ADSL Dataset",
        accept = ".csv",
        multiple = FALSE
      )
      
    ),
    
    mainPanel(
      
      h3("Uploaded File Information"),
      verbatimTextOutput("file_info"),
      
      h3("Dataset Preview"),
      tableOutput("data_preview"),
      
      h3("Dataset Dimensions"),
      verbatimTextOutput("data_dimensions")
      
    )
  )
)

server <- function(input, output) {
  
  uploaded_data <- reactive({
    
    req(input$dataset)
    
    read.csv(
      input$dataset$datapath,
      stringsAsFactors = FALSE
    )
    
  })
  
  output$file_info <- renderPrint({
    
    req(input$dataset)
    
    input$dataset[, c("name", "size", "type")]
    
  })
  
  output$data_preview <- renderTable({
    
    head(uploaded_data(), 10)
    
  })
  
  output$data_dimensions <- renderPrint({
    
    dim(uploaded_data())
    
  })
  
}

shinyApp(ui = ui, server = server)
