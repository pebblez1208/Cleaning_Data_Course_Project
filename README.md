---
title: "README"
author: "Pebblez"
date: "2025-09-18"
output: word_document
---

## README
This repository contains the files created for the Peer-graded Assignment: Getting and Cleaning Data Course Project.

The purpose of this project is to demonstrate your ability to collect, work with, and clean a data set.

The data used in this project were provided by the course and downloaded from 
https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip

and represent data collected from the accelerometers from the Samsung Galaxy S smartphone
A full description is available at the site where the data was obtained:

http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

##Files in this Repository

1. **`Codebook.md`**
This file describes the variables, the data, and any transformations or work that was performed to clean up the data.

2. **`README.md`**
This file which explains the analysis files contained in the repo.


3. **`run_analysis.R`**
An R script called run_analysis.R that does the following:
    - Merges the training and the test sets to create one data set.
    - Extracts only the measurements on the mean and standard deviation for each measurement. 
    - Uses descriptive activity names to name the activities in the data set
    - Appropriately labels the data set with descriptive variable names. 
    - From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject.

4. **`tidy_average_data.txt`**
A txt file containing the final tidy data set with the average of each variable for each activity and each subject.