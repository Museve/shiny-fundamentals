# Shiny Fundamentals: A Practical R Shiny Learning Repository
![Shiny Fundamentals](shiny_funda.jpg)

## 1. Project Overview

This repository documents my practical learning journey in R Shiny application development. It contains practical exercises, standalone R scripts, and Shiny applications covering the fundamental concepts required to develop interactive and reusable applications.

The focus is on learning by building, experimenting with code, and progressively applying concepts to analytical applications.

## 2. Learning Objectives

- Understand Shiny application architecture.
- Build interactive user interfaces.
- Understand reactive programming and event handling.
- Work with Shiny input and output components.
- Develop dynamic user interfaces.
- Create reusable Shiny modules.
- Understand communication between modules.
- Build interactive analytical dashboards.
- Apply Shiny concepts to clinical-trial data analysis.

## 3. Topics Covered

### UI Components and Layouts
- `tabPanel()` and `tabsetPanel()`
- `conditionalPanel()`
- `box()`, `valueBox()` and `infoBox()`
- `fluidPage()`, `fluidRow()` and `column()`
- `selectInput()` and `selectizeInput()`
- `radioButtons()` and `checkboxInput()`
- `dateInput()` and `dateRangeInput()`
- `checkboxGroupInput()`
- `textAreaInput()`
- `fileInput()`
- `downloadButton()` and `downloadHandler()`

### Reactive Programming
- `reactive()`
- `eventReactive()`
- `observeEvent()`
- `reactiveVal()`
- Reactive dependencies and data filtering.

### Shiny Modules
- Basic module development.
- Reusable modules.
- Multiple module instances.
- Passing and returning reactive values.
- Module communication.

### Dynamic User Interfaces
- `uiOutput()` and `renderUI()`
- Multiple dynamic input types.
- `updateSelectInput()`
- `updateSliderInput()`
- `insertUI()`
- Dependent inputs.
- Resetting dependent inputs.
- Comparing `renderUI()` and `updateSelectInput()`.

## 4. Technologies and Packages

The project uses R and the Shiny ecosystem, including:

- **shiny:** Interactive web application development.
- **shinydashboard:** Dashboard layouts and components.
- **dplyr:** Data manipulation.
- **ggplot2:** Data visualization.
- **plotly:** Interactive visualizations.
- **DT:** Interactive data tables.
- **admiral:** Clinical-trial analysis datasets for practical exercises.

## 5. Clinical Trials Dashboard

The project also includes practical application of Shiny concepts to clinical-trial data exploration and visualization using datasets from the `admiral` R package.

Local simulated patient-level datasets are excluded from GitHub and must be supplied or regenerated locally where required.

## 6. Future Development

Planned areas of further development include:

- Advanced Shiny modules and reactive workflows.
- Machine learning integration.
- Functional programming in R.
- The `purrr` package.
- Clinical-trial data visualization.
- Application testing and quality control.
- Shiny application deployment.

## 7. Author

**Eric Anjeo**

R Programmer | Statistical Programmer | Biostatistics

This repository is part of my ongoing professional development in R programming, statistical programming, and interactive analytical application development.

---

*Learning by building, practising, and continuously improving.*