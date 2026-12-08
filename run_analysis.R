####OPTIONAL - Download files and unzip
if(!file.exists("data")) {
dir.create("data")
}
#fileUrl <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
#download.file(fileUrl, destfile = "./data/getdata_projectfiles_UCI HAR Dataset.zip", mode = "wb")
#unzip("./data/getdata_projectfiles_UCI HAR Dataset.zip",exdir = "./data")
#dateDownloaded<-date()
####

#READ DATA
list.files("./data/UCI HAR Dataset")
activitylabels<-read.table("./data/UCI HAR Dataset/activity_labels.txt")
features<-read.table("./data/UCI HAR Dataset/features.txt")
list.files("./data/UCI HAR Dataset/test")
xtest <- read.table("./data/UCI HAR Dataset/test/X_test.txt")
ytest <- read.table("./data/UCI HAR Dataset/test/y_test.txt")
subjecttest <- read.table("./data/UCI HAR Dataset/test/subject_test.txt")
list.files("./data/UCI HAR Dataset/train")
xtrain <- read.table("./data/UCI HAR Dataset/train/X_train.txt")
ytrain <- read.table("./data/UCI HAR Dataset/train/y_train.txt")
subjecttrain <- read.table("./data/UCI HAR Dataset/train/subject_train.txt")

#STEP 3 - NAME ACTIVITIES (AND LABEL VARIABLES)
#names(ytest)    
names(ytest) <- "activity"
#names(ytrain)  
names(ytrain)<- "activity"
#names(activitylabels) 
names(activitylabels) <- c("activity", "activityname")
ytest$activity <- activitylabels$activityname[
    match(ytest$activity, activitylabels$activity)
]
ytrain$activity <- activitylabels$activityname[
    match(ytrain$activity, activitylabels$activity)
]
names(xtrain) <- features[,2]
names(xtest) <- features[,2]
xtest$activity <- ytest$activity
xtrain$activity <- ytrain$activity
names(subjecttest) <- "subject"
names(subjecttrain)<- "subject"
test <- cbind(subjecttest, xtest)
train <- cbind(subjecttrain, xtrain)

#STEP 1 MERGE TRAIN AND TEST IN ONE DATASET
testandtrain <- rbind(train, test)

# STEP 2 EXTRACTS MEAN AND STANDARD DEVIATION FOR EACH MEASUREMENT 
meanstd<-grepl("mean()", names(testandtrain), fixed = TRUE) |
          grepl("std()", names(testandtrain), fixed = TRUE)
testtrainmeanstd <- testandtrain[, c("subject", "activity", names(testandtrain)[meanstd])]

#STEP 4 MODIFY LABELS TO MAKE THEM DESCRIPTIVE
names(testtrainmeanstd)
names(testtrainmeanstd) <- gsub("^t", "time", names(testtrainmeanstd))
names(testtrainmeanstd) <- gsub("^f", "frequency", names(testtrainmeanstd))
names(testtrainmeanstd) <- gsub("\\(|\\)", "", names(testtrainmeanstd))
names(testtrainmeanstd) <- gsub("-", "", names(testtrainmeanstd))
names(testtrainmeanstd) <- gsub("Acc", "accelerometer", names(testtrainmeanstd))
names(testtrainmeanstd) <- gsub("Gyro", "gyroscope", names(testtrainmeanstd))
names(testtrainmeanstd) <- gsub("Jerk", "jerksignal", names(testtrainmeanstd))
names(testtrainmeanstd) <- gsub("Mag", "magnitude", names(testtrainmeanstd))
names(testtrainmeanstd) <- gsub("BodyBody", "body", names(testtrainmeanstd))
names(testtrainmeanstd)
#transform chategorical variables in factor class 
testtrainmeanstd$activity <- as.factor(testtrainmeanstd$activity)
testtrainmeanstd$subject <- as.factor(testtrainmeanstd$subject)

#STEP 5 NEW DATA SET with the AVG of each variable for each activity and each subject
testtrainbyactsub <- aggregate(. ~ subject + activity,
                      data = testtrainmeanstd,
                      mean)
nrow(testtrainbyactsub)  #to check if we have 30 subject * 6 activities rows
write.table(testtrainbyactsub,
            file = "UCIHARtidydata.txt",
            row.names = FALSE)
#list.files() #check if .txt file exists