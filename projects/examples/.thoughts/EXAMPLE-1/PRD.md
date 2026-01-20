# EXAMPLE-1: Hello World Frontend-Backend Integration

## Background

The frontend and backend submodules have been initialized but are not yet connected:
- **Backend**: Express.js server on port 3001 with a single endpoint returning `{ message: 'Hello from backend!' }`
- **Frontend**: Next.js 16 application showing default landing page

This task establishes basic connectivity between the two services.

## Goals

- Create a basic "Hello World" integration between Next.js frontend and Express.js backend
- Demonstrate end-to-end connectivity in the example project

## Requirements

### Functional

- The frontend homepage shall fetch data from the backend API
- The frontend shall display the message received from the backend
- The frontend shall show a loading state while fetching
- The frontend shall display an error message if the backend is unreachable

### Non-Functional

- The backend shall enable CORS for the frontend origin
- The integration shall work in local development (localhost)

## Notes

- Success: User visits http://localhost:3000 and sees "Hello from backend!" displayed
- Out of scope: Production deployment, environment-based API URLs, authentication
