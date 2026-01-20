# TECH-1 Implement Authentication

## Background

Our website currently has no authentication. All pages are publicly accessible, which presents security and privacy concerns. We need to implement a secure authentication system for external users.

## Goals

- Implement secure authentication for external users visiting our website
- Provide a seamless sign-in/sign-up experience
- Ensure compliance with data protection regulations

## Requirements

### Functional

- Home page and signin/signup pages should not require authentication. All other pages must redirect to signin.
- Allow signup with email and password. For now, do not support social login (Google, GitHub, etc.)
- Implement email verification for new signups
- Support password reset via email
- Session timeout after 24 hours of inactivity
- Must adhere to GDPR requirements (consent, data deletion requests)

### Non-Functional

- Implement with Auth0 as the identity provider
- Use JWT tokens for session management
- Passwords must meet minimum security requirements (8+ chars, mixed case, number)
- Rate limit login attempts to prevent brute force attacks

## Notes

- See `example-auth-service` repo for a prior implementation reference
- The senior architect has provided a sample architecture diagram in @architecture.png
- Consider using Auth0's Universal Login for faster implementation
- GDPR compliance requires a cookie consent banner - coordinate with the legal team
