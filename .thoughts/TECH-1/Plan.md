# TECH-1 Implementation Plan

## Overview

This plan implements Auth0-based authentication for the website. The implementation is divided into phases with clear checkpoints for human review.

## Phase 1: Auth0 Setup & Backend Integration

### 1.1 Configure Auth0 Tenant
- Create Auth0 application (Single Page Application type)
- Configure allowed callback URLs, logout URLs, and web origins
- Set up email templates for verification and password reset
- Configure password policy (8+ chars, mixed case, number)

### 1.2 Backend Auth Middleware
**Files to modify:**
- `backend/src/middleware/auth.ts` (create)
- `backend/src/config/auth0.ts` (create)
- `backend/package.json` (add dependencies)

**Implementation:**
- Install `express-oauth2-jwt-bearer` and `jwks-rsa`
- Create middleware to validate JWT tokens from Auth0
- Add public route exceptions for health checks

**Checkpoint:** Verify middleware rejects requests without valid tokens

## Phase 2: Frontend Auth Integration

### 2.1 Install Auth0 React SDK
**Files to modify:**
- `frontend/package.json`
- `frontend/src/providers/AuthProvider.tsx` (create)
- `frontend/src/app/layout.tsx`

**Implementation:**
- Install `@auth0/auth0-react`
- Wrap app in Auth0Provider with tenant config
- Configure redirect URIs

### 2.2 Protected Route Component
**Files to modify:**
- `frontend/src/components/ProtectedRoute.tsx` (create)
- `frontend/src/app/(protected)/layout.tsx` (create)

**Implementation:**
- Create HOC that redirects unauthenticated users to login
- Apply to all routes except home, signin, signup

### 2.3 Login/Logout UI
**Files to modify:**
- `frontend/src/components/AuthButton.tsx` (create)
- `frontend/src/app/page.tsx`

**Implementation:**
- Add login/logout button to header
- Show user info when authenticated

**Checkpoint:** Test full login flow end-to-end

## Phase 3: GDPR Compliance

### 3.1 Cookie Consent
**Files to modify:**
- `frontend/src/components/CookieConsent.tsx` (create)

### 3.2 Data Deletion Endpoint
**Files to modify:**
- `backend/src/routes/user.ts`

**Checkpoint:** Verify consent is recorded and deletion works

## Phase 4: Security Hardening

### 4.1 Rate Limiting
- Configure Auth0 attack protection
- Add rate limiting middleware to backend

### 4.2 Session Management
- Configure token expiration (24 hours)
- Implement token refresh flow

**Final Checkpoint:** Security review and penetration testing

## Dependencies

- Auth0 account with appropriate tier
- Environment variables: `AUTH0_DOMAIN`, `AUTH0_CLIENT_ID`, `AUTH0_AUDIENCE`
- Legal team approval for cookie consent copy

## Risks

- Auth0 free tier has rate limits; may need paid tier for production
- Email deliverability for verification emails
- GDPR compliance requires legal review
