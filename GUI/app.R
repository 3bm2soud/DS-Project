library(shiny)
library(ggplot2)
library(rpart)
library(rpart.plot)
library(plotly)

# 1. IMPORT SCRIPTS

source_files <- c(
  "../scripts/03_data_visualization_1.R",
  "../scripts/03_data_visualization_2.R",
  "../scripts/kmeans.R",
  "../scripts/05_decision_tree.R"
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
  # PAGE 1 - VISUALIZATION
  # ----------------------------------------
  
  tabPanel(
    
    title = "Visualization",
    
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
    ),
    
    div(
      class = "charts",
      
      div(
        class = "chart-card",
        h4("Price By Bedrooms"),
        plotOutput("price_bedroom", height = "300px")
      ),
      
      div(
        class = "chart-card",
        h4("Price By Condition"),
        plotOutput("price_condition", height = "300px")
      )
      
    ),
    
    div(
      class ="insight-card",
      h4("Property Features & House Prices"),
      h3("House prices show a stronger relationship with bedroom and bathroom count
         than with property condition and period of construction.")
    ),
    
    div(
      class = "charts",
      
      div(
        class = "chart-card",
        h4("Price By Bathrooms"),
        plotOutput("price_bathrooms", height = "300px")
      ),
      
      div(
        class = "chart-card",
        h4("Price By Construction Period"),
        plotOutput("price_construction", height = "300px")
      )
      
    ),
    
  ),
  
  
  
  
  # ----------------------------------------
  # PAGE 2 - Data Overview
  # ----------------------------------------
  
  tabPanel(
    
    title = "Data Overview",
    
    div(
      class = "hero",
      div(
        h1("A Complete Picture of the Housing Market"),
        p("Get a summarized view of the key visualizations,
          bringing together the main patterns, trends,
          and distributions observed across the housing dataset in one place.")
      )
    ),
    
    h2(class = "section-title", "Data Exploration"),
    
    div(
      class = "visualization-layout",
      
      div(
        class = "chart-card",
        h4("Data Overview"),
        plotOutput("plot_all", height = "1200px")
      ),
      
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
    "Decision Tree",
    
    div(
      class = "hero",
      div(
        h1("Decision Tree Analysis"),
        p("Explore how property characteristics are used to classify houses
          into different price categories.")
      )
    ),
    
    # 01 - PRICE CLASSIFICATION
    h2(class = "section-title", "Price Classification"),
    
    div(
      class = "charts",
      
      div(
        class = "chart-card",
        h4("House Price Distribution"),
        plotOutput("tree_price_distribution", height = "300px")
      ),
      
      div(
        class = "chart-card",
        h4("First Price Cutoffs"),
        plotOutput("first_cutoff", height = "300px")
      )
    ),
    
    div(
      class = "charts",
      
      div(
        class = "chart-card",
        h4("Final Price Cutoffs"),
        plotOutput("final_cutoff", height = "300px")
      ),
      
      div(
        class = "chart-card",
        h4("Number of Houses in Each Price Class"),
        plotOutput("tree_price_classes", height = "300px")
      )
    ),
    
    div(
      class = "insight-card",
      h4("Price Classification"),
      h3("Houses are grouped into three categories according to their market value."),
      p("Low: Up to 325,000 | Medium: 325,000–850,000 | High: Above 850,000")
    ),
    
    # 02 - DECISION TREE
    h2(class = "section-title", "Decision Tree Model"),
    
    div(
      class = "chart-card",
      h4("Decision Tree for Price Class"),
      plotOutput("decision_tree_plot", height = "650px")
    ),
    
    # 03 - MODEL EVALUATION
    h2(class = "section-title", "Model Evaluation"),
    
    div(
      class = "charts",
      
      div(
        class = "chart-card",
        h4("Test Accuracy"),
        h2(class = "metric-value", textOutput("tree_accuracy"))
      ),
      
      div(
        class = "chart-card",
        h4("Baseline Accuracy"),
        h2(class = "metric-value", textOutput("tree_baseline"))
      )
    ),
    
    div(
      class = "charts",
      
      div(
        class = "chart-card",
        h4("Confusion Matrix"),
        tableOutput("tree_confusion_matrix")
      ),
      
      div(
        class = "chart-card",
        h4("Correct Predictions per Class (Recall)"),
        tableOutput("tree_recall")
      )
    ),
    
    div(
      class = "chart-card",
      h4("Variable Importance"),
      plotOutput("tree_variable_importance", height = "400px")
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
  
  
  output$price_bedroom <- renderPlot({
    
    plot_price_bedroom()
    
  })
  
  output$price_condition <- renderPlot({
    
    plot_price_condition()
    
  })
  
  output$price_construction <- renderPlot({
    
    price_construction()
    
  })
  
  output$price_bathrooms <- renderPlot({
    
    price_bathrooms()
    
  })
  
  
  # ----------------------------------------
  # PAGE 2 - VISUALIZATION 2
  # ----------------------------------------
  
 
  
  
  output$plot_all <- renderPlot({
    
    plot_all()
    
  }, height = 1200)
  
  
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
  
  output$tree_price_distribution <- renderPlot({
    
    house_price_distribution()
    
  })
  
  output$first_cutoff <- renderPlot({
    
    house_price_1stCutoff()
    
  })
  
  output$final_cutoff <- renderPlot({
    
    house_price_final_cutoff()
    
  })
  
  
  output$tree_price_classes <- renderPlot({
    
    house_classes()
    
  })
  
  output$decision_tree_plot <- renderPlot({
    
    dicision_tree()
    
  })
  
  output$tree_confusion_matrix <- renderTable({
   
     as.data.frame.matrix(conf_matrix)
    
  },rownames = TRUE)
  
  output$tree_accuracy <- renderText({
    
    paste0(round(accuracy * 100, 1), "%")
    
  })
  
  output$tree_baseline <- renderText({
    
    paste0(round(baseline * 100, 1), "%")
    
  })
  
  output$tree_recall <- renderTable({
    
    data.frame(
      Price_Class = names(recall),
      Recall = paste0(round(recall * 100, 1), "%")
    )
    
  })
  
  output$tree_variable_importance <- renderPlot({
    
    variable_importance_plot()
    
  })
  
  
  
}


# ----------------------------------------
# 4. RUN APPLICATION
# ----------------------------------------

shinyApp(
  ui = ui,
  server = server
)
