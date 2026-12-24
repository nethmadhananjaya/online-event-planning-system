# Online Event Planning System

A web-based application for managing and organizing events. The system is developed as a Java web application using JSP, Servlets, HTML, CSS, JavaScript and MySQL.

> **Project note:** Check the project configuration and source code before publishing. Update any version numbers, credentials, screenshots, feature descriptions or file names below if they differ from your actual project.

## Demo

The project demonstration video is stored in the [`media`](media/) folder.

**[▶ Watch the Online Event Planning System demo](media/demo-video.mp4)**

To add or replace the video, place your recorded demonstration in the `media` folder and name it `demo-video.mp4`.

## Main technologies

- Java
- JavaServer Pages (JSP)
- Java Servlets
- HTML, CSS and JavaScript
- MySQL
- Apache Tomcat 9
- Eclipse IDE (or another Java web development IDE)

## Prerequisites

Install the following software before setting up the project:

1. **Java JDK** – Install a JDK version compatible with the Java version configured in the project.
2. **Eclipse IDE for Enterprise Java and Web Developers** – Used to import, configure and run the web application.
3. **Apache Tomcat 9** – The servlet container used to run the application.
4. **MySQL Server** – Stores the application's data.
5. **MySQL Workbench** (recommended) – Provides a graphical interface for creating the database and importing the SQL script.

Make sure Java, MySQL and Tomcat are installed and working before continuing.

## Setup and installation

### Step 1: Download the project

Clone the repository:

```bash
git clone https://github.com/<YOUR-GITHUB-USERNAME>/online-event-planning-system.git
```

Alternatively, download the repository as a ZIP file from GitHub and extract it.

### Step 2: Open the project in Eclipse

1. Start Eclipse.
2. Select **File → Import**.
3. Choose **General → Existing Projects into Workspace**. If the project is packaged as a web project and this option is unsuitable, use the appropriate Eclipse web-project import option.
4. Browse to the extracted project folder.
5. Select the project and click **Finish**.
6. Wait for Eclipse to finish building the project.
7. If Eclipse reports a missing JRE or server runtime, configure the installed JDK and Apache Tomcat 9 under **Window → Preferences → Java → Installed JREs** and **Server → Runtime Environments**.

### Step 3: Create the MySQL database

1. Start the MySQL server.
2. Open MySQL Workbench and connect to your local MySQL instance.
3. Locate the SQL database script included with the project (the project copy may be named `eventdb.sql`).
4. Open the script in MySQL Workbench.
5. Execute the script to create the database and its tables.
6. Refresh the **Schemas** panel and confirm that the database and tables have been created.

If the SQL script does not create the database automatically, create the database using the database name expected by the application's JDBC connection configuration, then execute the script.

### Step 4: Configure the database connection

1. In Eclipse, inspect the project's Java source files for the database connection code or database configuration file.
2. Find the JDBC URL, database name, MySQL username and password.
3. Update the values to match your local MySQL configuration.
4. Confirm that the MySQL JDBC driver is included in the project. If it is missing, add a compatible MySQL Connector/J dependency or JAR to the project's build path and deployment configuration.
5. Save the changes.

**Important:** Do not commit real database passwords or other secrets to a public GitHub repository. Use local configuration or environment variables for credentials where the application supports them.

### Step 5: Configure Apache Tomcat 9

1. In Eclipse, open the **Servers** view.
2. Select **New → Server**.
3. Choose **Apache → Tomcat v9.0 Server**.
4. Browse to your local Tomcat 9 installation directory.
5. Select the JDK/JRE configured for the project.
6. Finish the server setup.
7. Right-click the Tomcat server and choose **Add and Remove**.
8. Add the Online Event Planning System project to the configured server.
9. Apply the changes.

### Step 6: Run the application

1. Make sure MySQL is running.
2. In Eclipse, right-click the project.
3. Select **Run As → Run on Server**.
4. Choose the configured Apache Tomcat 9 server.
5. Start the server and wait for the application to deploy.
6. Open the application in a browser.

The expected local URL, if the deployed context path is `online-event-planning-system`, is:

```text
http://localhost:8080/online-event-planning-system/
```

If your Eclipse project or Tomcat deployment uses a different context path, use the path shown in the server configuration.

## Application pages

The application may include the following sections, depending on the features enabled in the project:

- Home
- About
- Planners
- Schedule
- Venue
- Hotels
- Gallery
- Request
- Contact
- Login and registration
- Admin dashboard

## Troubleshooting

### Tomcat shows HTTP Status 404

- Confirm that Tomcat has started successfully.
- Check that the project was added to the server and deployed without errors.
- Verify the application context path in Eclipse and use the matching URL.
- Check `web.xml` and the servlet annotations for the correct servlet URL mappings.
- Confirm that the requested servlet class exists, is compiled and is included in the deployed application.
- Review the Eclipse Console and Tomcat logs for deployment errors.

For example, if a login servlet is mapped to `/LoginControllerServlet`, the URL must match that mapping and the servlet must be deployed successfully.

### Database connection error

- Confirm that MySQL is running.
- Verify the database name, JDBC URL, username and password.
- Check that the MySQL JDBC driver is available to the deployed application.
- Confirm that the SQL script was executed successfully.

### JSP or Java compilation errors

- Check the JDK configured in Eclipse.
- Confirm that the project's Java compiler level is compatible with the installed JDK and Tomcat.
- Resolve missing libraries and project build-path errors.
- Clean and rebuild the project, then redeploy it to Tomcat.

## Repository structure

The project structure may vary. A typical Java web application contains:

```text
online-event-planning-system/
├── src/                  # Java source code
├── WebContent/           # JSP pages and web resources
├── media/
│   ├── demo-video.mp4    # Project demonstration video
│   └── README.md         # Media folder information
├── eventdb.sql           # Database setup script (if included)
├── README.md
└── .gitignore
```

Your actual Eclipse project may use `src/main/java`, `src/main/webapp`, or another folder layout.

## Demo video instructions

Record a short walkthrough showing:

1. The home page and navigation.
2. User registration and login.
3. The main event-planning features.
4. The request submission process.
5. The admin dashboard and relevant management features.
6. The application running successfully.

Save the recording as `media/demo-video.mp4`. Avoid recording passwords, private user information or database credentials.

## Author

**Your Name**

GitHub: [https://github.com/<YOUR-GITHUB-USERNAME>](https://github.com/<YOUR-GITHUB-USERNAME>)

## License

No license has been specified. All rights are reserved by the project owner unless a license is added to this repository.
