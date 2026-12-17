ds4eb_lesson_manifest <- function(year = current_year()) {
  release_token <- ds4eb_release_token(year)
  data.frame(
    lesson = c(
      "Welcome and Ice Breaker",
      "Species Distribution Modelling",
      "Our Way of R and Reproducibility",
      "Hypothesis Testing and Null Models",
      "Biodiversity and Richness",
      "Sample Standardisation and Resampling",
      "Functional Programming in the World of AI",
      "Deep Learning",
      "Analysing Community Data",
      "Exploring Past Vegetation Using Fossil Pollen",
      "Biases in Ecological and Paleoecological Data",
      "Version Control",
      "Project Management and Collaboration using GitHub",
      "Phylogenetic Data in Ecology",
      "Phylogenies in Community Ecology",
      "Ecology of Speciation, Extinction and Macroevolution",
      "Model Based Ordinations",
      "Reproducible Analytical Pipelines"
    ),
    repository = c(
      "SSoQE-Welcome_and_Ice_Breaker",
      "SSoQE-Species_Distribution_Modelling",
      "SSoQE-Our_Way_of_R_and_Reproducibility",
      "SSoQE-Hypothesis_Testing_and_Null_Models",
      "SSoQE-Biodiversity_and_Richness",
      "SSoQE-Sample_Standardisation_and_Resampling",
      "SSoQE-Functional_Programming_in_the_World_of_AI",
      "SSoQE-Deep_Learning",
      "SSoQE-Analysing_Community_Data",
      "SSoQE-Exploring_Past_Vegetation_Using_Fossil_Pollen",
      "SSoQE-Biases_in_Ecological_and_Paleoecological_Data",
      "SSoQE-Version_Control",
      "SSoQE-Project_Management_and_Collaboration_using_GitHub",
      "SSoQE-Phylogenetic_Data_in_Ecology",
      "SSoQE-Phylogenies_in_Community_Ecology",
      "SSoQE-Ecology_of_Speciation_Extinction_and_Macroevolution",
      "SSoQE-Model_Based_Ordinations",
      "SSoQE-Reproducible_Analytical_Pipelines"
    ),
    release_token = release_token,
    stringsAsFactors = FALSE
  )
}
