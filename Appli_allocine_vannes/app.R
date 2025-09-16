library(shiny)

# Define UI for application that draws a histogram
ui <- fluidPage(

    # Application title
    titlePanel("Application Allociné"),

    # Sidebar with a slider input for number of bins 
    sidebarLayout(
        sidebarPanel(
           selectInput("choix du genre","Choix du genre : ",choices=unique(data_allocine$genre))
        ),

        # Show a plot of the generated distribution
        mainPanel(
           plotOutput("distPlot")
        )
    )
)

# Define server logic required to draw a histogram
server <- function(input, output) {

    output$distPlot <- renderPlot({
      #Graphique avec date
      data_allocine %>% 
        filter(genre==input$choix_genre) %>%  #Filter sur le genre choisi
        mutate(annee_sortie=year(date_sortie)) %>% 
        count(annee_sortie) %>% 
        ggplot()+
        geom_line(aes(x=annee_sortie,y=n))+
        labs(title="Evolution du nombre de films par an")
    })
}

# Run the application 
shinyApp(ui = ui, server = server)
