ui <- fluidPage(
    
    titlePanel("Clinical Trial Treatment Explorer"),
    
    sidebarLayout(
        
        sidebarPanel(
            
            selectInput(
                inputId = "treatment",
                label = "Select Treatment Group:",
                choices = c("All", unique(trial$trt)),
                selected = "All"
            )
            
        ),
        
        mainPanel(
            h3("Patients Summary"),
            textOutput("patient_count"),
            textOutput("average_age"),
            h3("Patients Count"),
            tableOutput("patient_table")
            
        )
        
    )
    
)

server <- function(input, output, session) {
    
    filtered_trial <- reactive({
        
        if (input$treatment == "All") {
            
            trial
            
        } else {
            
            trial |>
                dplyr::filter(trt == input$treatment)
            
        }
        
    })
    
    output$patient_table <- renderTable({
        
        filtered_trial()
        
    })
    
    output$patient_count <- renderText({
        
        paste("Total Patients in ",input$treatment,nrow(filtered_trial()))
        
    })
    
    output$average_age <- renderText({
        
        paste("Average Patient Age in ",input$treatment,mean(filtered_trial()$age, na.rm = TRUE),"years")
        
    })
    
}

shinyApp(ui = ui, server = server)