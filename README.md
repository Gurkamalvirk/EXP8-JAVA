WebApp - Combined Servlet/JSP JDBC Example
==========================================
Contents:
- login.html                (Login form)
- employee.html             (Employee search / view)
- attendance.jsp            (Attendance JSP form)
- WEB-INF/web.xml           (Servlet mappings)
- WEB-INF/classes/com/example/servlets/LoginServlet.java
- WEB-INF/classes/com/example/servlets/EmployeeServlet.java
- WEB-INF/classes/com/example/servlets/AttendanceServlet.java
- build.sh                  (compile helper for Linux/Mac)
- build.bat                 (compile helper for Windows)
- libs/                     (place JDBC driver here)

Notes:
1) I could not include the MySQL Connector/J jar due to environment restrictions.
   Please download the appropriate 'mysql-connector-j-<version>.jar' from:
   https://dev.mysql.com/downloads/connector/j/
   and place it into WEB-INF/lib/ (create the folder) or into your Tomcat's lib/ directory.

2) Database credentials used in code:
   username: root
   password: password
   (You confirmed these earlier.)

3) Databases & tables:
   - CompanyDB.Employee(EmpID INT PRIMARY KEY, Name VARCHAR(50), Salary DECIMAL(10,2))
   - SchoolDB.Attendance(StudentID INT, Date DATE, Status VARCHAR(10))

4) To compile & deploy:
   - Using the provided build scripts will compile .java files into WEB-INF/classes.
   - Package the folder as a WAR or deploy the folder as a webapp to Tomcat's webapps/.

5) If you'd like, I can also produce a compiled WAR (with connector if you upload it), or
   compile the servlets for you — upload the connector jar here and I will re-create the zip including it.
