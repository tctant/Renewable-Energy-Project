library(shiny)
library(tidyverse)
library(plotly)

renew <- read_csv("data/renewable-electricity-generating-capacity-per-capita.csv")
colnames(renew) <- c("entity", "code", "year", "watts")

# same cleaning as analysis.Rmd
countries <- renew %>%
  filter(!is.na(code), nchar(code) == 3 | code == "OWID_KOS") %>%
  filter(!(entity == "Montenegro" & year < 2005)) %>%
  mutate(watts = ifelse(entity == "Barbados" & year == 2023, 250, watts))

world <- renew %>%
  filter(entity == "World")

country_list <- sort(unique(countries$entity))

ui <- fluidPage(
  titlePanel("Renewable Capacity by Country"),
  sidebarLayout(
    sidebarPanel(
      selectInput("country", "Choose a country:", choices = country_list, selected = "United States"),
      checkboxInput("showWorld", "Compare to the world", value = FALSE)
    ),
    mainPanel(
      tabsetPanel(
        tabPanel("Plot", plotlyOutput("trendPlot")),
        tabPanel("Model", verbatimTextOutput("modelSummary")),
        tabPanel("Data", tableOutput("dataTable"))
      )
    )
  )
)

server <- function(input, output) {
  
  selected <- reactive({
    countries %>%
      filter(entity == input$country)
  })
  
  output$trendPlot <- renderPlotly({
    p <- ggplot(selected(), aes(x = year, y = watts)) +
      geom_point(aes(color = input$country), size = 2) +
      geom_smooth(method = "lm", formula = y ~ I(x - 2000) + I((x - 2000)^2), se = FALSE, color = "red") +
      scale_color_manual(values = setNames(c("darkgreen", "blue"), c(input$country, "World"))) +
      theme_bw() + ggtitle(paste("Renewable capacity per Person in", input$country)) +
      xlab("Year") + ylab("Watts per Person") + labs(color = NULL) +
      theme(plot.title = element_text(face = "bold", hjust = 0.5, size = 14))
    
    # compare to world
    if (input$showWorld) {
      p <- p + geom_line(data = world, aes(x = year, y = watts, color = "World"), linetype = "dashed")
    }
    
    ggplotly(p)
  })
  
  # model section
  output$modelSummary <- renderPrint({
    fit <- lm(watts ~ I(year - 2000) + I((year - 2000)^2), data = selected())
    summary(fit)
  })
  
  # data table section
  output$dataTable <- renderTable({
    selected() %>%
      mutate(year = as.integer(year)) %>%
      select(year, watts)
  }, digits = 2)
}

shinyApp(ui = ui, server = server)