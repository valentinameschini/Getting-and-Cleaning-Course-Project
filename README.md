# Getting-and-Cleaning-Course-Project
Human Activity Recognition Dataset: Average Measurements by Subject and Activity

This repository contains the files required for the Coursera Getting and Cleaning Data Course Project.

Files
•	run_analysis.R: script that read data from UCI HAR Dataset (train and test data), perform the cleaning and tyding process and create a new dataset (“UCIHARtidydata.txt”) with the average of a subset of variables grouped by activity and subject. 
•	CodeBook.md: description of the variables and transformations performed to clean up the data
•	UCIHARtidydata.txt: final tidy dataset containing the average of each mean and standard deviation variable of the UCI HAR Dataset for each activity and subject.

How the script works
The script performs the following steps:
1.	[Optional] Download the UCI HAR Dataset zipped file and unzipped it. This part of the script is added as note (#) in case you have to download data from the site.
2.	Read the UCI HAR Dataset files (test and train sets).
3.	Replace activity IDs with descriptive activity names and label all variables in test and train datasets.
4.	Merge training and test datasets.
5.	Extract only the measurements on the mean() and std().
6.	Modify labels to provide descriptive variable names.
7.	Create a new independent tidy data set containing the average of each variable for each activity and subject.
8.	Writes the final dataset to dataforproject.txt.
   
Running the script
Create a “data” folder in the working directory.
Place the “UCI HAR Dataset” folder in the “data” folder and run:
source(“run_analysis.R”)
