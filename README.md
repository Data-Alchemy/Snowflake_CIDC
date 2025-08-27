

# Release Pipeline Documentation

## Overview

The release pipeline is configured in Gitlab to automate the deployment process across three distinct environments: Dev, Test, and Prod. Each stage in the pipeline is designed to handle specific deployment tasks, ensuring that the application is properly set up and configured in each environment.

## Deployment Process

To deploy your app using the release pipeline, follow these steps:

1. **Create a Pull Request**:
   - Create a pull request from your branch to the `release_pipeline` branch.
   - Ensure that the pull request is reviewed and approved by someone other than yourself.

2. **Automatic Deployments**:
   - Once the pull request is merged, the pipeline will automatically deploy your changes to the Dev and Test environments.

3. **Production Deployment**:
   - Deployment to the Prod environment requires additional approval from the Prod admins.
   - The Prod admins will review and approve the deployment in the pipeline.

## Pipeline Stages and Jobs

### 1. Dev Stage

#### Purpose:
The Dev stage is used for initial testing and development. It ensures that the application is correctly configured and can run in a development environment.

#### Key Steps:
- **Setup Python**: Installs the specified version of Python and adds it to the system path.
- **Install Python Packages**: Uses `pip` to install necessary Python packages, including `snowflake-cli-labs`.
- **Download Secure File**: Downloads a secure configuration file needed for deployment.
- **Move Secure File**: Moves the downloaded secure file to the appropriate directory.
- **Prepare Environment**: Runs a script to prepare the environment for the application.
- **Deploy Native App**: Sets the necessary environment variable and runs the application using the configuration file.
- **Run Python Script**: Executes a Python script as part of the deployment process.

### 2. Test Stage

#### Purpose:
The Test stage serves as a staging environment for pre-production testing. It closely mimics the production environment to catch any potential issues before deployment to Prod.

#### Key Steps:
- **Setup Python**: Installs the specified version of Python and adds it to the system path.
- **Install Python Packages**: Uses `pip` to install necessary Python packages, including `snowflake-cli-labs`.
- **Prepare Environment**: Runs a script to prepare the environment for the application.
- **Deploy Native App**: Sets the necessary environment variable and runs the application using the configuration file.
- **Run Python Script**: Executes a Python script as part of the deployment process.

### 3. Prod Stage

#### Purpose:
The Prod stage is the final deployment stage where the application is deployed to the production environment. It ensures the application is live and accessible to end-users.

#### Key Steps:
- **Setup Python**: Installs the specified version of Python and adds it to the system path.
- **Install Python Packages**: Uses `pip` to install necessary Python packages, including `snowflake-cli-labs`.
- **Prepare Environment**: Runs a script to prepare the environment for the application.
- **Deploy Native App**: Sets the necessary environment variable and runs the application using the configuration file.
- **Run Python Script**: Executes a Python script as part of the deployment process.

## How to Trigger the Pipeline

The pipeline is configured to trigger on changes to the `release` branch



# References

- [Getting Started with Snowflake Native Apps Quickstart](https://quickstarts.snowflake.com/guide/getting_started_with_native_apps/)

- [Snowflake Native App Developer Toolkit](https://www.snowflake.com/snowflake-native-app-developer-toolkit/?utm_source=github&utm_medium=github&utm_campaign=na-us-en-eb-developer-toolkit-github)
