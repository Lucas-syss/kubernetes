# Application Source Code

This directory contains the source code for the 3-Tier Application.

## Structure

-   `frontend/`: Contains the static HTML/JS for the frontend.
    -   `index.html`: The main interface.
-   `backend/`: Contains the Python Flask API.
    -   `app.py`: The application logic.
    -   `Dockerfile`: Instructions to build the backend image.
    -   `requirements.txt`: Python dependencies.

## Building

The backend image is built automatically by the `scripts/apply.sh` script using the Dockerfile in `backend/`.
The frontend is a static file injected into an Nginx container via a Kubernetes ConfigMap.
