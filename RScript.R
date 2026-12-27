#MEASURED VARIABLES

#Numeric Main Dependent variable
class(Data$`Behaviour Extremity score`)

#Categorical Variables, ranked 0-3, 1-4, or 0-4, and then totaled into the numeric scores seen in data-set
#Main Independent Variable:
class(Data$`Hours spent per playing session`)
#Note: this does not represent the actual hours of each respondent, but is a ranked score from intervals provided in the survey question:
#I don't play - 0 score
#Less than 1 hour - 1 score
#1-2 hours - 2 score
#3-4 hours - 3 score
#5+ hours - 4 score

#Possible Controls:
class(Data$`Years of playing games`)
class(Data$`Frequency of playing`)
class(Data$Trolling)
class(Data$`Company for playing`)
class(Data$`Type of games played`)
class(Data$`Explicit games`)

#binary variable, gender: male=1, female=0
class(Data$Gender)

#Boxplots
boxplot(Data$`Behaviour Extremity score`, main = "Boxplot of Behaviour Extremity Score", ylab = "Behaviour Score", col = "blue")
summary(Data$`Behaviour Extremity score`)
#minimally rightwards skewed, few extreme values on the greater side pushing mean behaviour slightly up from the median

boxplot(Data$`Hours spent per playing session`, main = "Boxplot of Hours spent gaming", ylab = "Hour categories", col = "red")
#very symmetric data, there is an equal divide of the range from non-players to infrequent players to frequent then to regular players.
#this data is hence representative of the population of university students (to clarify: our population is not limited only to game players)
#this tells us that in a random sample of LUMS students, there is a relatively normal distribution of game playing duration.
barplot(Data$`Hours spent per playing session`, main = "Barplot of Hours spent gaming", ylab = "Hour categories", col = "red")
summary(Data$`Hours spent per playing session`)
#data is not skewed, as the mean and median are very similar

gendertable <- table(Data$Gender)
barplot(gendertable, main = "Barplot of Gender", ylab = "Male = 1, Female = 0", col = "red")
#24 female respondents, 50 male respondents. This may give the impression of inequal representation, but further analysis
#and comparison in the test of this control ahead in this R script shows that gender is an ineffective control, as it did not
#impact significantly our dependent variable of Behaviour Extremity.

#MAIN PROJECT HYPOTHESIS TEST: Our project aims to test whether there is a significant impact of the hours spent 
#by university students playing games on their behaviour in terms of extremity.
#Null hypothesis: H0: Hours spent playing games has no effect on behaviour extremity (B1 = 0)
#Alternative hypothesis: H1: Hours spent playing significantly affects behaviour extremity (B1 ≠ 0)
#alpha = 0.05, or 5% and confidence level = 95%

#hypothesis testing on mean behavior score
#Null hypothesis: H0: Mean behaviour score is equal to the sample mean score i.e. 24.3 (mu = 24.3)
#Alternative hypothesis: H1: Mean behaviour score is greater than, or more extreme, than this sample mean (mu>24.3)
t.test(Data$`Behaviour Extremity score`, mu=24.3,alt="greater")
#p-value = 0.48, at 5% significance, we fail to reject the null hypothesis, and conclude that mu is not greater than 24.3, and
#behaviors of the population are not more extreme than the sample mean's behavior.

#scatter plot
help(plot)
plot(Data$`Hours spent per playing session`,Data$`Behaviour Extremity score`,main="Scatterplot", xlab="Hours spent per playing session", ylab="Behaviour Extremity score", xlim=c(0,5),ylim=c(15,40))
abline(lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session`), col="black")

#correlation and covariance
cor(Data$`Hours spent per playing session`, Data$`Behaviour Extremity score`, use="complete.obs")
#correlation = 0.13, they are weakly correlated
cor(Data[1:7], use='complete.obs')

#regression WITHOUT CONTROLS
lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session`)
reg1 <- lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session`)
summary(reg1)
#Ho: B1 = 0, H1: B1 not equal to 0, alpha=5%. Mean b1 of sample=0.553.
#analysis: B0 = 23.21, B1= 0.553, for every 1 unit increase in hourly intervals spent playing games, there is an increase in 
#average behaviour extremity by 0.553 units (not very high). p-value for slope (0.278): This is not statistically significant 
#(p > 0.05), so we accept the null Ho at 5% significance and can say that
#the population slope B1 is not different than 0. This suggests there may be no change in behaviour when there is an 
#increase in the amount of time spent playing video games. Moreover, only about 1.6% (R-Squared) of the variation in behaviour 
#extremity score is explained by the hours spent playing which is low.


#INCLUDING CONTROLS INTO OUR REGRESSION
#possible controls: 
#Years of playing games
#Frequency of playing
#Explicit games
#Company for playing
#Type of games played
#Trolling
#Gender

#before adding any control to regression, check: test its correlation with the dependent variable, with the independent variable,
#and drop any control which doesn't meet standard for a good control which is: correlation with both variables > 0.10


#1. YEARS OF PLAYING GAMES
#based on correlation tests, we test whether we should accept the control or not as a valid control (cor for both dep and indep vars > 0.10)
cor.test(Data$`Years of playing games`, Data$`Behaviour Extremity score`)
#0.067 correlation with behavior. p value = 0.56, accept null that cor is 0. Control is rejected.
cor.test(Data$`Years of playing games`, Data$`Hours spent per playing session`)
#0.611 correlation with time spent playing. very high but control is rejected due to above.

#regression with this control below is not required as the control is rejected
regwithyearsofgaming <- lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session` + Data$`Years of playing games`)
summary(regwithyearsofgaming)
#Analysis: B0 = 23.3, B1=0.59, B2=-0.063. P value of B1 is now 0.355, has increased, higher chances of accepting null that B1=0. Further
#reinforcing that time spent playing video games does not impact behaviour. B2 is negative, and p value is 0.907, showing how long
#respondents have spent playing in their lives is statistically insignificant and not does impact behavior either.


#2. FREQUENCY OF PLAYING

cor.test(Data$`Frequency of playing`, Data$`Behaviour Extremity score`)
# -0.043 correlation with behavior. p value = 0.7, accept null that cor is 0. Control is rejected.
cor.test(Data$`Frequency of playing`, Data$`Hours spent per playing session`)
# 0.5 correlation with time spent playing. very high but control is rejected due to above.

#discard regression below as control rejected
regwithfrequency <- lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session` + Data$`Frequency of playing`)
summary(regwithfrequency)


#3. EXPLICITNESS OF GAMES

cor.test(Data$`Explicit games`, Data$`Behaviour Extremity score`)
# 0.126 correlation with behavior. Control could be accepted.
cor.test(Data$`Explicit games`, Data$`Hours spent per playing session`)
# 0.48 correlation with time spent playing. Control IS ACCEPTED.

#Regression below is accepted.
regwithexplicit <-lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session` + Data$`Explicit games`)
summary(regwithexplicit) 
#null hypothesis is B1=0 (no relationship between behaviour extremity and hours spent playing, after controlling for explicitness of games)
#alternate hypothesis is B1 not equal to 0 (hours spent playing does impact behaviour extremity after controlling for explicitness of games)
#alpha=5%
#Analysis: 0.378 increase in behaviour extremity when hours spent playing increases by 1 level, but since p value is high at 5% significance
#we fail to reject null hypothesis that B1 is equal to 0, so we can say that slope is not different than 0 and this suggests 
#no statistically significant relationship between our main dependent and independent variable after controlling for 
#explicitness of the games played.


#4. COMPANY WHEN PLAYING, where a higher score is given when playing alone, lower the more it is played with friends

cor.test(Data$`Company for playing`, Data$`Behaviour Extremity score`)
# 0.14 correlation with behavior. Control could be accepted. (+, increase in control/playing alone more can lead to more extreme behaviors)
cor.test(Data$`Company for playing`, Data$`Hours spent per playing session`)
# approx 0.10 correlation with time spent playing. Control can be ACCEPTED, but with room for doubt.

#Regression below is accepted.

regwithcompany<-lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session` + Data$`Company for playing`)
summary(regwithcompany)
#null hypothesis is B1=0 (no relationship between behaviour extremity and hours spent playing, after controlling for company when playing)
#alternate hypothesis is B1 not equal to 0 (hours spent playing does impact behaviour extremity after controlling for company when playing)
#alpha=5%
#Analysis: B1= 0.49 increase in average behaviour extremity when hours spent playing increases by 1 level, but since p value is high, at 5% significance
#we fail to reject null hypothesis so we can say that slope is not different than 0 which suggests that there is no statistically significant 
#relationship between our main dependent and independent variable after controlling for whether games are played with company or not.


#5. TYPES OF GAMES PLAYED, SCORED IN TERMS OF VIOLENCE

cor.test(Data$`Type of games played`, Data$`Behaviour Extremity score`)
# 0.0068 correlation with behavior. Control is rejected.
cor.test(Data$`Type of games played`, Data$`Hours spent per playing session`)
# 0.3 correlation with time spent playing, high but control is rejected due to above.

#regression below is discarded.
regwithtype <-lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session` + Data$`Type of games played`)
summary(regwithtype)


#6. EXPERIENCE WITH BULLYING OR TROLLING

cor.test(Data$Trolling, Data$`Behaviour Extremity score`)
# 0.158 correlation with behavior. Control may be accepted. (+, increase in control/bullying can lead to more extreme behaviors)
cor.test(Data$Trolling, Data$`Hours spent per playing session`)
# 0.083 correlation with time spent playing, not as high as 0.1 but may be included due to link with behavior.
#sign here also matters, says that the higher the experience of being bullied either in game, the more one plays. this makes sense
#for real-life bullying ((+) cor) but if bullying occurs in game, people may play less, which is a negative correlation, 
#hence this may lower the correlation. However as this control affects both the behavior of a person and how often they play, 
#it should be controlled for in regression. Control is ACCEPTED.

#regression below is accepted
regwithtrolling <-lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session` + Data$Trolling)
summary(regwithtrolling)
#null hypothesis is B1=0 (no relationship between behaviour extremity and hours spent playing, after controlling for trolling or bullying experience)
#alternate hypothesis is B1 not equal to 0 (hours spent playing does impact behaviour extremity after controlling for trolling or bullying experience)
#alpha=5%
#Analysis: B1=0.5 increase in average behavior extremity when hours spent playing increases by a level, but since p value is high at 5% significance
#we fail to reject null hypothesis so the slope is not different than 0 which suggests no statistically significant relationship between our main dependent
#and independent variable after controlling for experience of trolling or bullying in game or in real life.


#7. GENDER, male = 1, female = 0
#does hours per session differ by gender?
#H0: μ male = μ female (No difference in mean playing time by gender)
#H1: μ male not equal to μ female (A difference in playing time exists by gender)
t.test(Data$`Hours spent per playing session` ~ Data$Gender)
#mean of females: 1.41 time spent playing (between 0.5 to 2 hours), mean of males = 2.3 time spent playing (between 1-4 hours)
#p value = 0.00226, at 5% significance, reject null and can say that the mean hours spent playing games is different between the
#two genders.

# Does behavior differ by gender?
#H0: μ male = μ female (No difference in behavior score by gender)
#H1: μ male not equal to μ female (A difference in behavior score exists by gender)
t.test(Data$`Behaviour Extremity score` ~ Data$Gender)
#mean of females: 24.75 behavior, mean of males = 24.12 behavior score. 
#p=0.6, at 5% significance, we fail to reject the null and can conclude that mean behaviour scores between the genders are
#NOT different. Gender does not affect behavior score. Therefore gender is not a good control.
#REJECT gender as a control.
genderbehav <- table(Data$Gender, Data$`Behaviour Extremity score`)
barplot(genderbehav, beside=T, xlab = "Behaviour Score", ylab = "Frequency",col =c("pink", "blue"))
genderhours <- table(Data$Gender, Data$`Hours spent per playing session`)
barplot(genderhours, beside=T, xlab = "Hours Score", ylab = "Frequency", col = c("pink", "blue"))


#INCLUDING ALL ACCEPTED CONTROLS INTO REGRESSION
#Accepted controls are: Explicitness of games, Company when playing, experience with trolling/bullying

#H0: B1 = 0 (No effect of hours spent playing on behavior extremity)
#H1: B1 ≠ 0 (Playing time significantly affects behavior extremity)
regwithall <- lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session` + Data$`Explicit games` + Data$Trolling + Data$`Company for playing`)
summary(regwithall)
#analysis: 
#Each unit of Hours spent playing on estimate increases average extreme behavior by 0.327, but as p is 0.576, we fail to reject null and conclude that
#B1 is not different than 0, and hours spent playing does not impact behavior in a linear sense.
#All three controls also have p‑values above 0.10, hence seem statistically insignificant
#Both the independent variable and the controls are statistical insignificant according to this linear regression.


#NOW, TESTING USING A QUADRATIC RELATIONSHIP


plot(Data$`Hours spent per playing session`, Data$`Behaviour Extremity score`, xlab = "Hours per Session", ylab = "Behaviour Extremity Score", main = "Raw Scatter: Hours vs. Behaviour")
lines(loess.smooth(Data$`Hours spent per playing session`,Data$`Behaviour Extremity score`),col = "blue",lwd = 2)

#SHOWS THAT THE BEHAVIOUR PIVOTS UP FOR LONGER HOURS SESSIONS OF PLAYING GAMES, but slightly dips down initially for lower hours of playing
#this may be a non-linear relationship. If we add the squared term of hours played instead, we may be able to capture the exponential
#increase in behaviour for higher duration sessions and low changes in behaviour for lower duration sessions

normallinear <- lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session` + Data$`Explicit games` + Data$Trolling + Data$`Company for playing`)
plot(normallinear, which = 1) 

Data$hoursSquared<-Data$`Hours spent per playing session`^2
ifquadratic <- lm(Data$`Behaviour Extremity score`~Data$`Hours spent per playing session` + Data$hoursSquared + Data$`Explicit games` + Data$Trolling + Data$`Company for playing`)
summary(ifquadratic)

anova(normallinear, ifquadratic, test = "F")
#in anova, p = 0.0418 < 0.05 so reject the null hypothesis that the quadratic term is not better suited for explaining the relationship.
#so adding squared‑hours significantly improves the model’s fit and anova prefers the quadratic model at 5% significance level.
#Hence, it is better to use the quadratic relation for hours played per session.
#ANALYSIS: The linear hours per session term shows a NEGATIVE impact on average behavior of –2.8390, with a p value of 0.086.
#this suggests a slight decrease in average behavior score per extra hour at low session lengths (approx. less than 1.8 hour score) and this is somewhat statistically significant. 
#The quadratic term has a slope of +0.7984 at a p value of 0.042 which is quite statistically significant! Hence, there is a 
#significant upward curvature at longer durations of playing sessions, which means average behaviour may tend to get 
#extreme when students play for higher durations (more than 1.8 hrs). The linear term suggests behaviour is impacted very little, and may even slightly 
#decrease in extremity when students start to play games for a few hours, meaning if someone plays no games at all, they may
#have a more extreme behaviour in comparison to someone who plays for a short while (less than 1.8 hours) perhaps due to recreational effect etc.
#Our controls with their high p values are not statistically significant, but they may still absorb potential variations 
#in the variables due to their correlations.
#(The adjusted R square is low at 4.6% meaning with the included accepted controls, this model explains only 4.6% of the behavior
#of the students.)
#(1.8 is the estimated point on the curve where behavior extremity begins to peak upwards at a higher rate)

#Conclusion:
#There is a quadratic statistically significant relationship between the hours spent playing video games per session
#and the extremity of behaviour of that student. The quadratic term of hours spent and behavior has a slope value of
#+0.79, meaning a 0.79 increase in average behaviour extremity score when playing at a squared step longer duration of gaming sessions.
#This is at a p value of 0.0418 which is statistically significant and hence we can accept this relation at a 5% significance.
#On the other hand, the linear term shows a negative slope of -2.8 with a marginal level of statistic significance of p value
#0.0858, which suggests for smaller durations of gaming, the behaviour may actually reduce in extremity. 
#Therefore, we can conclude in a single statement that for smaller (less than approx. 1.8 hours) sessions of gaming, behavior may either
#be not impacted by the time spent playing, or may improve (due to relaxation etc), but for higher durations of gaming 
#(upwards of approx. 1.8 hours), behavior worsens at an increasing non-linear rate, possibly due to more exposure to violence.
#Overall, there is a statistically significant quadratic relationship between hours spent playing and behavior.






#extra code just to create a table for the slides
# Install stargazer package (only run this once)
install.packages("stargazer")

# Load the package
library(stargazer)

# Run your regression
reg1 <- lm(Data$`Behaviour Extremity score` ~ Data$`Hours spent per playing session`)

# Export regression table to HTML
stargazer(reg1, type = "html", title = "Regression Results: Behaviour Extremity ~ Hours Spent Gaming",
          out = "regression_output.html")

# Install required packages (only once)
install.packages("officer")
install.packages("flextable")
install.packages("modelsummary")

# Load packages
library(officer)
library(flextable)
library(modelsummary)

# Run your regression
reg1 <- lm(Data$`Behaviour Extremity score` ~ Data$`Hours spent per playing session`)

# Create Word document
doc <- read_docx()

# Add title
doc <- body_add_par(doc, "Regression Results", style = "heading 1")

# Add regression table
reg_table <- modelsummary(reg1, output = "flextable")
doc <- body_add_flextable(doc, reg_table)

# Save the document
print(doc, target = "Regression_Results.docx")


