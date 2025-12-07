# Amri

Full‑stack application with a Flutter frontend and a Node.js backend.

## Overview

This project is organized as a monorepo with two main parts:

- **frontend** – Flutter application (mobile / possibly web) located in `frontend/`
- **backend** – Node.js server located in `backend/`

## Tech Stack

- **Frontend**: Flutter, Dart
- **Backend**: Node.js (see `backend/package.json` for details)
- **Package manager (backend)**: npm

## Project Structure

```text
amri/
  frontend/
    lib/
      main.dart        # Flutter entry point
    ...
  backend/
    src/
      index.js         # Node.js backend entry point
    package.json
    package-lock.json
  README.md
```

## Getting Started

### Prerequisites

- Git
- Node.js and npm
- Flutter SDK (and a configured device/emulator)

### Backend Setup

```bash
cd backend
npm install
npm start
```

By default, the backend will start on the port defined in `src/index.js` or configuration (adjust as needed).

### Frontend Setup

In a new terminal:

```bash
cd frontend
flutter pub get
flutter run
```

Select your target device/emulator when prompted.

## Running the App

1. Start the **backend** server.
2. Run the **frontend** Flutter app.
3. Ensure the frontend is configured to call the backend API URL and port.

## Git & GitHub

This repository is intended to be hosted on GitHub under the user `SHRIMONESH`.

Basic flow:

1. Initialize Git and commit the project.
2. Create a new GitHub repository (e.g. `amri`).
3. Add the GitHub remote.
4. Push the local code to GitHub.

## License

Add your preferred license here.
