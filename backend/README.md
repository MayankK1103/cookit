# CookIt Backend

Java + Spring Boot backend for CookIt.

## Prerequisites (one-time setup on this Mac)

1. Install a JDK. Recommended: Java 21 (LTS).
   brew install openjdk@21
   Then follow the "For your shell profile" instructions brew prints, or symlink it:
   sudo ln -sfn /opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk-21.jdk

   Verify: java -version   (should print 21.x)

2. Install Maven (skip this if you plan to only build/run through IntelliJ, which bundles its own Maven).
   brew install maven
   Verify: mvn -version

3. Recommended IDE: IntelliJ IDEA Community Edition (free).
   brew install --cask intellij-idea-ce
   Open this `backend` folder in IntelliJ as a Maven project (File > Open, select this folder — IntelliJ detects pom.xml automatically).

## Running it

Start the database first (needs Docker Desktop running), inside this backend/ folder:
    docker compose up -d

Then start the app:
    mvn spring-boot:run

To look inside the database:
    docker compose exec db psql -U cookit
    \dt          lists the tables
    \d step      shows one table's columns and rules
    \q           quits

Or in IntelliJ: open BackendApplication.java and click the green run arrow next to `public class BackendApplication`.

Then visit http://localhost:8080/health in a browser — you should see:
    CookIt backend is running

That confirms the whole toolchain works. From here we build out entity/ (domain classes), repository/, service/, and real controllers.
