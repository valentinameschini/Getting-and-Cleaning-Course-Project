##codebook
Data Source
The source data are from the Human Activity Recognition Using Smartphones Dataset. The experiments were carried out with 30 volunteers performing six activities while wearing a Samsung Galaxy S II smartphone on the waist. The smartphone accelerometer and gyroscope signals were used to generate a set of measurements in both the time and frequency domains. 
A full description is available at the site where the data was obtained:
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

Original Data
The original dataset include the following files, that have been used for this project:
1)	activity labels.txt': links the class labels with their activity name;
2)	X_train.txt: training set of the 561 sensor-derived features obtained from accelerometer and gyroscope signals;
3)	y_train.txt: training labels;
4)	X_test.txt: test set of the 561 sensor-derived features obtained from accelerometer and gyroscope signals;
5)	y_test.txt: test labels
6)	subject_train.txt: subject who performed the activity. Its range is from 1 to 30.
7)	subject_test.txt: subject who performed the activity. Its range is from 1 to 30.
Data Transformation
The following steps were performed:
1.	Labelled all variables in train and test datasets;
2.	Replaced activity IDs with descriptive activity names;
3.	Merged train and test datasets.
4.	Extracted only measurements containing mean() and std().
5.	Renamed variables to make them more descriptive.
6.	Transformed categorical variables (activity and subject) in factor variables.
7.	Created a new tidy dataset containing the average of each variable for each activity and each subject.
Variables
- subject
Identifier of the participant who performed the activity. Values range from 1 to 30. 
- activity
Type of activity performed:
•	WALKING
•	WALKING_UPSTAIRS
•	WALKING_DOWNSTAIRS
•	SITTING
•	STANDING
•	LAYING 
- Measurement Variables
The features of the original database originate from accelerometer and gyroscope 3-axial raw signals in the time and frequency domains. Then the body linear acceleration and angular velocity were derived in time to obtain Jerk signals and the magnitude of these three-dimensional signals were calculated using the Euclidean norm. 
The project dataset contains 66 variables of mean and standard deviation measurements derived from the above mentioned features.
Variable name conventions:
time:	Time domain signal (originally prefix t)
frequency:	Frequency domain signal (originally prefix f)
Body:	Body motion signal
gravity:	Gravity component signal
accelerometer:	Accelerometer measurement (originally prefix Acc)
gyroscope:	Gyroscope measurement (originally prefix Gyro)
jerksignal:	Time derivative of acceleration or angular velocity
 (originally prefix Jerk)
magnitude:	Signal magnitude calculated using the Euclidean norm
(originally prefix Mag)
mean:	Mean value
std	Standard deviation
Examples:
•	timeBodyaccelerometermeanX
•	frequencyBodyaccelerometerjerksignalstdY
Final Data Set
The final tidy dataset “UCIHARtidydata.txt” contains one row for each combination of subject and activity and the value of each measurement variable is the average calculated across all observations for that subject and activity combination. The resulting dataset contains 180 observations (30 subjects × 6 activities) and 68 variables.

