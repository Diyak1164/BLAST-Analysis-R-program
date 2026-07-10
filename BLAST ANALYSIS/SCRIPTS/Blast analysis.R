library(dplyr)
library(ggplot2)

blast=read.csv("blast_analysis.csv")
View(blast)
colnames(blast) <- c(
  "Query_ID",
  "Subject_ID",
  "Percent_Identity",
  "Alignment_Length",
  "Mismatches",
  "Gap_Opens",
  "Query_Start",
  "Query_End",
  "Subject_Start",
  "Subject_End",
  "Evalue",
  "Bit_Score"
)
head(blast)

#Graph 1
ggplot(blast,aes(x=Percent_Identity))+
  geom_histogram(fill="lightblue",color="blue")+
  labs(title = "DISTRIBUTION OF PERCENT IDENTITY",
       x="Percent Identity",
       y="Number of hits")+
  theme_minimal()

#Graph 2
ggplot(blast[1:20,],aes(x=reorder(Subject_ID,Bit_Score),y=(Bit_Score)))+
  geom_col(fill="purple")+
  labs(title = "Top 20 BLAST",
       x="Subject ID",
       y="Bits Score")+
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
  theme_classic()

