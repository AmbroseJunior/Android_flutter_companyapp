

### 📘 **LEARNING_LOG.md**

**Problem:**
In Exercise 1, the employee data was only stored temporarily in memory, so all records disappeared each time the app restarted. I needed to implement a way to store the data permanently on the device without using an external SQL database.

**Solution:**
I decided to use **Hive**, a lightweight NoSQL database for Flutter.
First, I added the `hive` and `hive_flutter` dependencies in `pubspec.yaml`.
Then I created an `Employee` model class and generated a Hive adapter using the build runner.
I initialized Hive in `main.dart`, opened a box called `employeesBox`, and used it to save, read, update, and delete employee data.
I also added notifications (SnackBars) to confirm when data was successfully saved or deleted.
To make the UI reactive, I used `ValueListenableBuilder` so that the list of employees updates automatically when the database changes.

**Lesson Learned:**
I learned how Hive stores structured data locally in Flutter apps and how to generate type adapters.
I also learned the importance of keeping code modular — separating model, screens, and data logic makes the project easier to maintain.
Finally, I practiced version control with Git, created a feature branch, and pushed changes to GitHub using proper commits and a pull request.

