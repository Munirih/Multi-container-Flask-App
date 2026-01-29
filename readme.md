# Simple Multi-container Flask Application

## Flask + MySQL + Redis using Docker Compose

This guide walks you through running a complete multi‑container application 

## Prerequisites

- Python 3.11 or newer 
- Docker Desktop
- VsCode

### Step 1: Dowload the zip file and unzip into your local machine

Open the folder in VSCode

### Step 2: Create a virtual environment and activate the virtual environment

- Open the terminal and run the following command:

python -m venv venv

- Activate the virtual environment by running the following command:

venv\Scripts\activate

### Step 3: Install the python python packages needed to run the application

- Run the following command to install the dependencies contained in the requirements.txt file:

python install -r requirements.txt

### Step 4: Configure the environment variables

- Create a .env file in the project root and add the variables needed to be loaded into the Docker containers.  

- The following command will create the .env file and copy the content of .env.example into it

cp .env.example .env

### Step 5: Create a Dockerfile that will build the app docker image

### Step 6: Create a docker-compose.yml file
The file must include:
- web service
-  msql service
-  redis service
-  volumes to persist data 
-  networks for the containers to talk to each other 
  
### Step 7: Create the data directories for mysql and redis databases

- Type the following command in Git Bash terminal, not powershell
  
mkdir -p data/{mysql,redis} logs/web

### Step 8: Build and run  the containers with the following command:

docker-compose up -d --build

### Verify all containers are running with the following command:

docker-compose ps

![alt text](image-3.png)

### Open the app in your browser as seen in the pictures below

http://localhost:5000

![alt text](image-1.png)

![alt text](image-2.png)

