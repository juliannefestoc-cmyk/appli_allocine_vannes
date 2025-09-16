#
# This is the user-interface definition of a Shiny web application. You can
# run the application by clicking 'Run App' above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)

# Define UI for application that draws a histogram
fluidPage(
  
  # Application title
  titlePanel("App allociné"),
  
  
  sidebarLayout(
    sidebarPanel(
      
      selectInput("choix_genre", "choix du genre :", choices = c("Tous les genres ", unique(data_allocine$genre)))
      
    ),
    
    # afficher le graph d'evolution 
    mainPanel(
      plotOutput("plot_evolution")
    )
  )
)

