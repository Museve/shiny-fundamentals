
library(shiny)
library(dplyr)

adsl <- data.frame(
  USUBJID = paste0("SUBJ-", 1:10),
  TRT01A = rep(c("Drug A", "Placebo"), each = 5),
  AGE = c(25, 32, 41, 55, 68, 22, 35, 47, 59, 72) 
)

ui <- fluidPage(
  
  titlePanel("Clinical Trial Data Export"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      selectInput(
        inputId = "treatment",
        label = "Select Treatment",
        choices = c("All", unique(adsl$TRT01A))
      ),
      
      downloadButton(
        outputId = "download_adsl",
        label = "Download ADSL"
      )
      
    ),
    
    mainPanel(
      tableOutput("adsl_table")
    )
  )
)

server <- function(input, output) {
  
  # 1. Filter the ADSL dataset
  filtered_data <- reactive({
    
    data <- adsl
    
    if (input$treatment != "All") {
      data <- data %>%
        filter(TRT01A == input$treatment)
    }
    
    data
    
  })
  
  # 2. Display filtered data
  output$adsl_table <- renderTable({
    
    filtered_data()
    
  })
  
  # 3. Generate downloadable file
  output$download_adsl <- downloadHandler(
    
    # Name of the downloaded file
    filename = function() {
      
      paste0(
        "ADSL_",
        input$treatment,
        "_",
        Sys.Date(),
        ".csv"
      )
      
    },
    
    # Write the actual dataset
    content = function(file) {
      
      write.csv(
        filtered_data(),
        file,
        row.names = FALSE
      )
      
    }
    
  )
  
}

shinyApp(ui = ui, server = server)
