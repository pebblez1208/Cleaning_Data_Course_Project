library(dplyr)
library(reshape2)
##Read in common datasets

features<- read.csv("features.txt", header=FALSE, sep="")
names<- as.list(features$V2)
activity_labels<- read.csv("activity_labels.txt", header=FALSE, sep="")

##Read in test data

subject_test<- read.csv("subject_test.txt", header=FALSE, col.names="subjectid")
X_test<- read.csv("X_test.txt", header=FALSE, sep = "", col.names=names)
y_test <- read.csv("y_test.txt", header=FALSE, col.names = "activity")

    #collect test data into one dataframe
test_data<- cbind(subject_test, y_test, X_test)

##Read in training data

subject_train<- read.csv("subject_train.txt", header=FALSE, col.names="subjectid")
X_train<- read.csv("X_train.txt", header=FALSE, sep = "", col.names=names)
y_train <- read.csv("y_train.txt", header=FALSE, col.names = "activity")

    #collect train data into one dataframe
train_data<- cbind(subject_train, y_train, X_train)

##Merge the training and the test sets to create one data set.

data<- rbind(test_data, train_data)
data_names<- (colnames(data))

##Extracts only the measurements on the mean and standard deviation for each measurement.

    #subset mean and standard deviation values
mean_std<- data[,grep("mean|std", data_names, value=TRUE)]

    #combine only mean and standard deviation values with identifying/categorical variables
subset_data<- cbind(data[ ,c("subjectid", "activity")], mean_std)

    #clean and simplify column names
colnames(subset_data) <- gsub("\\.+", "", names(subset_data)) %>% tolower()


##Use descriptive activity names to name the activities in the data set

activity_labels$V2 <- activity_labels$V2 %>% gsub(pattern="_",replacement="") %>% tolower()
values<- activity_labels$V2

subset_data$activity = as.character(subset_data$activity)

subset_data$activity <- gsub("1", activity_labels$V2[1], subset_data$activity) 
subset_data$activity <- gsub("2", activity_labels$V2[2], subset_data$activity)
subset_data$activity <- gsub("3", activity_labels$V2[3], subset_data$activity)
subset_data$activity <- gsub("4", activity_labels$V2[4], subset_data$activity)
subset_data$activity <- gsub("5", activity_labels$V2[5], subset_data$activity)
subset_data$activity <- gsub("6", activity_labels$V2[6], subset_data$activity)

##From the data set in step 4, creates a second, independent tidy data set with 
# the average of each variable for each activity and each subject.

tidy_data <- subset_data %>%
    group_by(subjectid, activity) %>%
    summarize_all(mean)
                  

## Create a txt file from your data set with write.table() using row.name=FALSE. 

write.table(tidy_data, "tidy_average_data.txt", row.names = F, col.names= T, sep = "\t")


