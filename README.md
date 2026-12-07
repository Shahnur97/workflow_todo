# WorkFlow
A mobile task management app built with Flutter and a custom FastAPI backend. WorkFlow helps you plan your day, organize tasks into lists, break work into subtasks, and see how productive you've been.

# Screens
  - Today: your agenda for the day</br>
  - Lists: tasks grouped into projects or lists</br>
  - Task Detail: task information with subtasks</br>
  - Insights: a summary of your productivity (in progress)</br>

# Features
  - Create, edit, complete and delete tasks (full CRUD through the API)</br>
  - Organize tasks into lists</br>
  - Subtasks inside each task</br>
  - Productivity insights (in progress)</br>

# Tech stack
  - <b>Frontend:</b> Flutter, Dart, Provider</br>
  - <b>Backend:</b> Python, FastAPI, SQLite</br>
  - <b>Design:</b> UI based on a Stitch design</br>

# Getting started
<b>Backend</b>
  1. cd backend
  2. pip install -r requirements.txt
  3. uvicorn main:app --reload
<b>App</b>
  1. cd app
  2. flutter pub get
  3. Set the API based URL in the app. For a physical phone, use your PC,s local IP address instead of  `localhost`

# Screenshot
![Home](screenshots/tasks.jpg)
![Home](screenshots/new_task.jpg)
![Home](screenshots/task_detail.jpg)
![Home](screenshots/lists.jpg)

# Author
Mohammad Shah Nur
