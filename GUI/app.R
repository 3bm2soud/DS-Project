library(shiny)
library(ggplot2)

# 1. IMPORT SCRIPTS

source_files <- c(
  "../scripts/03_data_visualization_1.R",
  "../scripts/visualization2.R",
  "../scripts/kmeans.R",
  "../scripts/apriori.R"
)

for (file in source_files) {
  
  if (file.exists(file)) {
    source(file, local = globalenv())
    message("Loaded: ", file)
  } else {
    message("Waiting for file: ", file)
  }
  
}


ui <- navbarPage(
  
  title = "House Price Analysis",
  
  id = "main_nav",
  
  collapsible = TRUE,
  
  inverse = TRUE,
  
  header = tags$head(
    
    tags$title("House Price Analysis"),
    
    tags$link(
      rel="stylesheet",
      type = "text/css",
      href ="style.css"
    )
    
  ),
  
  
  # ----------------------------------------
  # PAGE 1 - VISUALIZATION 1
  # ----------------------------------------
  
  tabPanel(
    
    title = "Visualization 1",
    
    div(
      class = "hero",
      div(
        h1("House Price Analysis"),
        p("Explore house price distributions and property relationships.")
      )
    ),
    
    h2(class = "section-title", "Exploratory Data Analysis"),
    
    div(
      class = "charts",
      
      div(
        class = "chart-card",
        h4("Price Distribution"),
        plotOutput("price_plot", height = "300px")
      ),
      
      div(
        class = "chart-card",
        h4("Living Area vs House Price"),
        plotOutput("living_plot", height = "300px")
      )
      
    ),
    
    div(
      class = "insight-card",
      h4("Most Frequent Price Range"),
      h3(tableOutput("price_range")),
      textOutput("house_count")
    )
    
  ),
  
  
  # ----------------------------------------
  # PAGE 2 - VISUALIZATION 2
  # ----------------------------------------
  
  tabPanel(
    
    title = "Visualization 2",
    
    div(
      class = "hero",
      div(
        h1("Additional Visualizations"),
        p("Discover further patterns and relationships in the housing dataset.")
      )
    ),
    
    h2(class = "section-title", "Data Exploration"),
    
    div(
      class = "charts",
      
      div(
        class = "chart-card",
        h4("Visualization 2 - Plot 1"),
        plotOutput("viz2_plot1", height = "300px")
      ),
      
      div(
        class = "chart-card",
        h4("Visualization 2 - Plot 2"),
        plotOutput("viz2_plot2", height = "300px")
      )
      
    )
    
  ),
  
  
  # ----------------------------------------
  # PAGE 3 - K-MEANS
  # ----------------------------------------
  
  tabPanel(
    
    title = "K-Means",
    
    div(
      class = "hero",
      div(
        h1("K-Means Clustering"),
        p("Discover groups of houses with similar characteristics.")
      )
    ),
    
    h2(class = "section-title", "Clustering Results"),
    
    div(
      class = "chart-card",
      
      h4("Cluster Visualization"),
      
      plotOutput("kmeans_plot", height = "400px")
      
    ),
    
    div(
      class = "chart-card",
      
      h4("Cluster Information"),
      
      tableOutput("kmeans_table")
      
    )
    
  ),
  
  
  # ----------------------------------------
  # PAGE 4 - Decision Tree
  # ----------------------------------------
  
  tabPanel(
    
    title = "Decision Tree",
    
    div(
      class = "hero",
      div(
        h1("Decision Tree"),
        p("Discover relationships between property characteristics.")
      )
    ),
    
    h2(class = "section-title", "Decision Tree"),
    
    div(
      class = "chart-card",
      
      h4("Frequent Itemsets"),
      
      tableOutput("apriori_itemsets")
      
    ),
    
    div(
      class = "chart-card",
      
      h4("Generated Association Rules"),
      
      tableOutput("apriori_rules")
      
    )
    
  ),
  # ----------------------------------------
  # App-Footer
  # ----------------------------------------
  
  footer = tags$footer(
    class = "app-footer",
    
    div(
      class = "footer-content",
      
      # Project identity
      div(
        class = "footer-brand",
        h3("House Price Analysis"),
        p("Exploring housing data through visualization, clustering, and Decision Tree.")
      ),
      
      # Branch links
      div(
        class = "footer-links-container",
        
        # First column
        div(
          class = "footer-links",
          h4("Project Branches"),
          tags$a(href = "https://github.com/3bm2soud/DS-Project/tree/main",
                 target = "_blank", "Main Branch"),
          tags$a(href = "https://github.com/3bm2soud/DS-Project/tree/Data-Understanding",
                 target = "_blank", "Data Understanding"),
          tags$a(href = "https://github.com/3bm2soud/DS-Project/tree/Data-Cleaning",
                 target = "_blank", "Data Cleaning"),
          tags$a(href = "https://github.com/3bm2soud/DS-Project/tree/Visualization-1",
                 target = "_blank", "Visualization 1")
        ),
        
        # Second column
        div(
          class = "footer-links",
          h4("More Contributions"),
          tags$a(href = "https://github.com/3bm2soud/DS-Project/tree/Visualization-2",
                 target = "_blank", "Visualization 2"),
          tags$a(href = "https://github.com/3bm2soud/DS-Project/tree/K-means",
                 target = "_blank", "K-Means"),
          tags$a(href = "https://github.com/3bm2soud/DS-Project/tree/Decision-tree",
                 target = "_blank", "Decision Tree"),
          tags$a(href = "https://github.com/3bm2soud/DS-Project/tree/GUI",
                 target = "_blank", "GUI")
        )
      ),
      
      # Repository
      div(
        class = "footer-links",
        h4("Repository"),
        tags$a(
          href = "https://github.com/3bm2soud/DS-Project",
          target = "_blank",
          "View on GitHub"
        )
      )
    ),
    
    # Footer bottom
    div(
      class = "footer-bottom",
      "House Price Analysis | Faculty of Computers and Data Science | Copyrights are reserved for KFT©"
    )
  ),
)  





# ----------------------------------------
# 3. SERVER
# ----------------------------------------
server <- function(input, output, session) {
  
  
  # ----------------------------------------
  # HELPER FUNCTION: RUN A TEAMMATE'S PLOT
  # ----------------------------------------
  
  run_plot <- function(function_name, ...) {
    
    fn <- get0(
      function_name,
      envir = .GlobalEnv,
      mode = "function"
    )
    
    validate(
      need(
        is.function(fn),
        paste("Waiting for function:", function_name)
      )
    )
    
    fn(...)
    
  }
  
  
  # ----------------------------------------
  # HELPER FUNCTION: GET TEAMMATE'S RESULTS
  # ----------------------------------------
  
  get_results <- function(function_name) {
    
    fn <- get0(
      function_name,
      envir = .GlobalEnv,
      mode = "function"
    )
    
    validate(
      need(
        is.function(fn),
        paste("Waiting for function:", function_name)
      )
    )
    
    fn()
    
  }
  
  
  # ----------------------------------------
  # PAGE 1 - VISUALIZATION 1
  # ----------------------------------------  
  output$price_plot <- renderPlot({
    
    plot_price_distribution()
    
  })
  
  
  output$living_plot <- renderPlot({
    
    plot_living_area()
    
  })
  
  
  output$price_range <- renderTable({
    
    get_price_range()
    
  })
  
  
  # ----------------------------------------
  # PAGE 2 - VISUALIZATION 2
  # ----------------------------------------
  
  output$viz2_plot1 <- renderPlot({
    
    run_plot("plot_visualization2_1")
    
  })
  
  
  output$viz2_plot2 <- renderPlot({
    
    run_plot("plot_visualization2_2")
    
  })
  
  
  # ----------------------------------------
  # PAGE 3 - K-MEANS
  # ----------------------------------------
  
  output$kmeans_plot <- renderPlot({
    
    run_plot("plot_kmeans")
    
  })
  
  
  output$kmeans_table <- renderTable({
    
    get_results("get_kmeans_results")
    
  })
  
  
  # ----------------------------------------
  # PAGE 4 - Decision Tree
  # ----------------------------------------
  
  output$apriori_itemsets <- renderTable({
    
    get_results("get_apriori_itemsets")
    
  })
  
  
  output$apriori_rules <- renderTable({
    
    get_results("get_apriori_rules")
    
  })
  
}


# ----------------------------------------
# 4. RUN APPLICATION
# ----------------------------------------

shinyApp(
  ui = ui,
  server = server
)
