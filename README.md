# CS333 Final Project - Testing and DevOps

## Project Overview

This project is an extension of a previous database project developed
for CS457. The application is a fashion runway database that allows
users to log in, browse runway looks, search for specific clothing
items or designers, view designer information, and save looks to a
personal wishlist.

The purpose of this final project was to expand the existing
application by implementing unit testing, integration testing,
automated testing, automated building, and automated deployment.

## Technologies Used

- Python
- Flask
- PostgreSQL
- HTML and CSS
- unittest
- Coverage.py
- GitHub Actions
- Docker
- Docker Compose

## Project Structure

- `finalproject.py` - Main Flask application
- `templates/` - HTML templates
- `static/` - Application images and static files
- `tests/` - Unit tests
- `integration_tests/` - Integration tests
- `database.sql` - Database schema and initial data
- `requirements.txt` - Python dependencies
- `Dockerfile` - Application container configuration
- `docker-compose.yml` - Application and database deployment
- `.github/workflows/ci.yml` - Automated CI/CD workflow

## Unit Testing

Unit tests were implemented using Python's unittest framework.
Mock and patch were used to simulate database interactions without
modifying the actual PostgreSQL database.

The unit tests cover user login, viewing and searching runway looks,
adding looks to a wishlist, viewing the wishlist, viewing designer
information, and logging out.

### Running Unit Tests

Install the required dependencies:
- pip install -r requirements.txt

Run the unit tests:
- python -m unittest discover -s tests -v

### Code Coverage + Unit Test Results

- Total unit tests: 15
- Passed: 15
- Failed: 0
- Achieved coverage: 88%

## Integration Testing

Five integration tests were implemented to verify interactions
between the Flask application and PostgreSQL.

1. User Login - Verifies that user information is correctly inserted
   into and retrieved from the database.
2. Viewing Runway Looks - Verifies that runway looks are retrieved
   and displayed correctly.
3. Searching Runway Looks - Verifies that searching returns the
   correct database records.
4. Adding to Wishlist - Verifies that selected looks are inserted
   into the user's wishlist.
5. Viewing Wishlist - Verifies that saved looks are retrieved and
   displayed correctly.

### Running Integration Tests

Create a separate PostgreSQL database named `final_test` and
initialize it using `database.sql`.

Configure the database environment variables in your terminal:
- export DB_NAME=final_test
- export DB_USER=postgres
- export DB_HOST=localhost
- export DB_PORT=5432
- export SECRET_KEY=test_key
- read -s -p "Database password: " DB_PASSWORD
- export DB_PASSWORD

Run the integration tests:
- python -m unittest discover -s integration_tests -v

### Integration Test Results

- Total integration tests: 5
- Passed: 5
- Failed: 0

## Continuous Integration and Deployment

GitHub Actions is used to automate testing, building, and deployment.
The workflow automatically runs whenever a commit is pushed or a
pull request is created or updated.

The workflow performs the following steps:

1. Checks out the repository.
2. Sets up Python.
3. Installs project dependencies.
4. Initializes a PostgreSQL test database.
5. Runs all unit tests.
6. Verifies that unit test coverage meets the 75% requirement.
7. Runs all integration tests.
8. Builds the application using Docker.
9. Deploys the application using Docker Compose.
10. Verifies that the deployed application is accessible.
11. Stops and removes the temporary deployment containers.

If testing or building fails, the application will not proceed
to the deployment step.

## One-Click Deployment

The workflow can also be triggered manually through GitHub Actions.

1. Navigate to the Actions tab in the repository.
2. Select the CI workflow.
3. Click Run workflow.
4. Select the main branch.
5. Click Run workflow to start the process.

This automatically tests, builds, deploys, and verifies the
application in the GitHub Actions environment.

## Final Results

| Requirement | Result |
|---|---|
| Central GitHub repository | Completed |
| Unit testing | 15/15 passed |
| Minimum 75% unit test coverage | 88% achieved |
| Minimum 5 integration tests | 5/5 passed |
| Automated testing | Completed |
| Automated building | Completed |
| Automated deployment verification | Completed |
| Manual one-click workflow | Successful |

## Author
Jasmine Kong
