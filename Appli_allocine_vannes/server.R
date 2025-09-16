library(shiny)

# Define server logic required to draw a histogram
function(input, output, session) {
  
  output$plot_evolution <- renderPlot({
    
    # graph sur l'évolution du nombre de films par ans
    data_allocine %>% 
      filter(genre == input$choix_genre) %>%  # filtrer sur le genre choisi par l'utilisateur
      mutate(annee_sortie = year(date_sortie)) %>% 
      count(annee_sortie) %>% 
      ggplot() +
      geom_line(aes(x = annee_sortie, y = n))+
      labs(title = "Evolution du nombres de films par an", 
           subtitle = paste0("genre choisi : ", input$choix_genre))
    
  })
  
}

