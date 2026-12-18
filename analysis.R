# Project: Online Shopper Purchase Intention
# Team: Cheritha Kondru, Sujith Umapathy
# Data: Online Shoppers Purchasing Intention Dataset
# Source: UCI Machine Learning Repository / Kaggle
# Kaggle link: https://www.kaggle.com/datasets/henrysue/online-shoppers-intention

# libraries
library(tidyverse)
library(pROC)
library(randomForest)
library(arm)

# load data
data <- read.csv("data/online_shoppers_intention.csv")

# preprocessing
data$Revenue <- as.factor(data$Revenue)
data$Weekend <- as.factor(data$Weekend)
data$VisitorType <- as.factor(data$VisitorType)
data$Month <- as.factor(data$Month)

# check structure
str(data)

# ----------------------------
# EDA
# ----------------------------

ggplot(data, aes(x = ProductRelated_Duration)) +
  geom_histogram(bins = 30, fill = "#2c7fb8", color = "white") +
  labs(title = "Product Related Duration", x = "Duration", y = "Count") +
  theme_minimal()

ggplot(data, aes(x = BounceRates)) +
  geom_histogram(bins = 30, fill = "#41ab5d", color = "white") +
  labs(title = "Bounce Rates", x = "Bounce Rate", y = "Count") +
  theme_minimal()

ggplot(data, aes(x = Revenue, y = ProductRelated_Duration, fill = Revenue)) +
  geom_boxplot() +
  scale_fill_manual(values = c("#9ecae1", "#3182bd")) +
  labs(title = "Product Duration vs Revenue",
       x = "Revenue",
       y = "Product Related Duration") +
  theme_minimal()

ggplot(data, aes(x = VisitorType, fill = Revenue)) +
  geom_bar(position = "dodge") +
  labs(title = "Visitor Type vs Revenue",
       x = "Visitor Type",
       y = "Count") +
  theme_minimal()

ggplot(data, aes(x = Weekend, fill = Revenue)) +
  geom_bar(position = "dodge") +
  labs(title = "Weekend vs Revenue",
       x = "Weekend",
       y = "Count") +
  theme_minimal()

# ----------------------------
# TRAIN TEST SPLIT
# ----------------------------

set.seed(123)

train_index <- sample(1:nrow(data), 0.7 * nrow(data))
train <- data[train_index, ]
test <- data[-train_index, ]

# ----------------------------
# LOGISTIC REGRESSION
# ----------------------------

model <- glm(Revenue ~ ProductRelated + ProductRelated_Duration + PageValues +
               BounceRates + ExitRates + VisitorType + Weekend,
             data = train,
             family = "binomial")

summary(model)

# predictions
prob <- predict(model, newdata = test, type = "response")
pred <- ifelse(prob > 0.5, "TRUE", "FALSE")
pred <- factor(pred, levels = levels(test$Revenue))

# confusion matrix
confusion_matrix <- table(Predicted = pred, Actual = test$Revenue)
confusion_matrix

# accuracy
accuracy <- mean(pred == test$Revenue)
accuracy

# ROC + AUC
roc_obj <- roc(test$Revenue, prob)
plot(roc_obj, main = "ROC Curve for Logistic Regression")
auc(roc_obj)

# ----------------------------
# RANDOM FOREST
# ----------------------------

set.seed(123)

rf_model <- randomForest(Revenue ~ ProductRelated + ProductRelated_Duration + PageValues +
                           BounceRates + ExitRates + VisitorType + Weekend,
                         data = train,
                         importance = TRUE)

rf_pred <- predict(rf_model, newdata = test)

rf_confusion_matrix <- table(Predicted = rf_pred, Actual = test$Revenue)
rf_confusion_matrix

rf_accuracy <- mean(rf_pred == test$Revenue)
rf_accuracy

importance(rf_model)
varImpPlot(rf_model)

# ----------------------------
# BOOTSTRAP VALIDATION
# ----------------------------

set.seed(123)

B <- 100
boot_acc <- numeric(B)

for(i in 1:B){
  
  sample_index <- sample(1:nrow(train), replace = TRUE)
  boot_train <- train[sample_index, ]
  
  boot_model <- glm(Revenue ~ ProductRelated + ProductRelated_Duration + PageValues +
                      BounceRates + ExitRates + VisitorType + Weekend,
                    data = boot_train,
                    family = "binomial")
  
  prob_boot <- predict(boot_model, newdata = test, type = "response")
  pred_boot <- ifelse(prob_boot > 0.5, "TRUE", "FALSE")
  pred_boot <- factor(pred_boot, levels = levels(test$Revenue))
  
  boot_acc[i] <- mean(pred_boot == test$Revenue)
}

mean(boot_acc)
sd(boot_acc)

# ----------------------------
# BAYESIAN LOGISTIC REGRESSION
# ----------------------------

bayes_model <- bayesglm(Revenue ~ ProductRelated + ProductRelated_Duration + PageValues +
                          BounceRates + ExitRates + VisitorType + Weekend,
                        data = train,
                        family = binomial())

summary(bayes_model)

prob_bayes <- predict(bayes_model, newdata = test, type = "response")
pred_bayes <- ifelse(prob_bayes > 0.5, "TRUE", "FALSE")
pred_bayes <- factor(pred_bayes, levels = levels(test$Revenue))

bayes_confusion_matrix <- table(Predicted = pred_bayes, Actual = test$Revenue)
bayes_confusion_matrix

bayes_accuracy <- mean(pred_bayes == test$Revenue)
bayes_accuracy

# ----------------------------
# PCA
# ----------------------------

numeric_data <- data %>%
  select_if(is.numeric)

pca <- prcomp(numeric_data, scale = TRUE)

summary(pca)

plot(pca, type = "l", main = "Scree Plot")