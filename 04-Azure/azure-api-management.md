# Azure API Management (APIM)

## 1. Introduction

Azure API Management (APIM) is a managed Azure service used to publish, secure, monitor, and manage APIs.

It acts as a gateway between API consumers and backend services.

For example, a company may have multiple backend services:

- User Management API
- Product API
- Payment API
- Order API

Instead of exposing every backend service directly, the company can use Azure API Management as a centralized API gateway.

## 2. What Is an API?

API stands for Application Programming Interface.

An API allows two software applications to communicate with each other.

Example:

A frontend application sends an HTTP request:

```http
GET /api/products
```

The backend processes the request and returns a response:

```json
{
  "id": 101,
  "name": "Laptop",
  "price": 55000
}
```

Common HTTP methods:

| Method | Purpose |
|---|---|
| GET | Retrieve data |
| POST | Create data |
| PUT | Update or replace data |
| PATCH | Partially update data |
| DELETE | Delete data |

## 3. What Is Azure API Management?

Azure API Management provides a centralized platform for managing APIs.

It includes three important components:

### API Gateway

Receives API requests and forwards them to the appropriate backend service.

### Management Plane

Used by administrators and developers to configure APIs, policies, products, and users.

### Developer Portal

Provides documentation and a place where API consumers can discover and test available APIs.

## 4. Azure API Management Architecture

```text
Frontend Application
        |
        v
Azure API Management
        |
        v
API Gateway
        |
        +------------------+
        |                  |
        v                  v
    User API           Product API
        |                  |
        v                  v
   User Database      Product Database
```

The API gateway can apply security, authentication, rate limits, and other policies before forwarding requests.

## 5. Important Features

| Feature | Purpose |
|---|---|
| API Gateway | Routes API requests |
| Authentication | Verifies API consumers |
| Rate Limiting | Limits request frequency |
| Quotas | Controls usage over a period |
| Policies | Applies request and response rules |
| Monitoring | Tracks API performance |
| Developer Portal | Publishes API documentation |
| Versioning | Manages different API versions |

## 6. API Products

An API product is a collection of APIs that can be offered to API consumers.

For example:

**Basic Product**
- Product API
- Limited request access

**Premium Product**
- Product API
- Order API
- Higher request limits

Products can have subscription requirements and access controls.

## 7. API Policies

Policies allow developers and administrators to control API behavior.

Examples include:

- Rate limiting.
- Request validation.
- Header modification.
- Authentication.
- Request transformation.
- Response caching.

### Example: Rate Limiting Policy

```xml
<policies>
    <inbound>
        <base />

        <rate-limit-by-key
            calls="10"
            renewal-period="60"
            counter-key="@(context.Subscription.Id)" />
    </inbound>

    <backend>
        <base />
    </backend>

    <outbound>
        <base />
    </outbound>

    <on-error>
        <base />
    </on-error>
</policies>
```

This example limits requests to 10 calls per 60 seconds per subscription key.

The exact behavior depends on the selected policy scope and configuration.

## 8. API Authentication and Security

API Management supports different security approaches.

### Subscription Keys

A subscription key identifies an API consumer or subscription.

Example HTTP header:

```http
Ocp-Apim-Subscription-Key: YOUR_SUBSCRIPTION_KEY
```

Never expose subscription keys in public repositories or frontend source code.

### OAuth 2.0

OAuth 2.0 allows applications to obtain access tokens through an authorization server.

### Microsoft Entra ID

Microsoft Entra ID can be used for identity and access management.

### JWT Validation

APIM can validate JSON Web Tokens using the `validate-jwt` policy.

Security should also be enforced by backend services where appropriate.

## 9. Rate Limiting vs Quotas

| Feature | Rate Limiting | Quotas |
|---|---|---|
| Purpose | Controls request frequency | Controls total usage |
| Example | 100 requests per minute | 10,000 requests per month |
| Main benefit | Protects APIs from excessive traffic | Controls overall consumption |

Both features can help protect backend services.

## 10. API Versioning

API versioning allows an API to evolve without immediately breaking existing consumers.

Example:

```text
/api/v1/products
/api/v2/products
```

Version 1 can continue serving existing applications while version 2 introduces new functionality.

APIM supports API version sets to organize different API versions.

## 11. API Monitoring

API Management can integrate with Azure Monitor and Application Insights.

Useful monitoring information includes:

- Total API requests.
- Failed requests.
- Response time.
- Backend response time.
- HTTP status codes.
- Gateway errors.

Common HTTP status codes:

| Code | Meaning |
|---|---|
| 200 | OK |
| 201 | Created |
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 429 | Too Many Requests |
| 500 | Internal Server Error |
| 502 | Bad Gateway |
| 503 | Service Unavailable |

## 12. Azure CLI: API Management

Azure CLI provides commands for managing API Management resources.

### Create a Resource Group

```bash
az group create \
  --name DevOps-APIM-RG \
  --location centralindia
```

### List API Management Services

```bash
az apim list \
  --output table
```

### Show an API Management Service

```bash
az apim show \
  --name YOUR_APIM_NAME \
  --resource-group DevOps-APIM-RG
```

### Check Available SKUs

```bash
az apim list-skus
```

### Important

Creating an API Management service requires a suitable SKU and configuration. Deployment time and available features depend on the selected tier and region.

Do not create a paid APIM instance just for practice without checking the estimated cost first.

## 13. APIM in a CI/CD Pipeline

API Management can be integrated into a CI/CD process.

Typical workflow:

```text
Developer Updates API
        |
        v
GitHub Repository
        |
        v
CI/CD Pipeline
        |
        v
Build and Test API
        |
        v
Deploy Backend API
        |
        v
Publish API Configuration
        |
        v
Azure API Management
        |
        v
Monitor API
```

API definitions and policies can be maintained as code and deployed through automated pipelines.

## 14. Best Practices

1. Use HTTPS for API communication.
2. Protect subscription keys and access tokens.
3. Use OAuth 2.0 or Microsoft Entra ID where appropriate.
4. Configure rate limits and quotas.
5. Monitor API failures and latency.
6. Use API versioning.
7. Keep API specifications in source control.
8. Apply least-privilege access.
9. Avoid exposing backend services unnecessarily.
10. Review APIM costs and select the appropriate tier.

## 15. Common Problems and Solutions

| Problem | Possible Cause | Solution |
|---|---|---|
| 401 Unauthorized | Missing or invalid credentials | Check authentication |
| 403 Forbidden | Insufficient access | Review permissions and policies |
| 404 Not Found | Incorrect API URL or operation | Verify API path |
| 429 Too Many Requests | Rate limit exceeded | Review rate-limit policy |
| 500 Internal Server Error | Backend application error | Check backend logs |
| 502 Bad Gateway | Backend connection problem | Check backend endpoint |
| 503 Service Unavailable | Backend or gateway unavailable | Check service health and configuration |

## 16. DevOps Interview Questions

**Q1. What is Azure API Management?**

Azure API Management is a managed service for publishing, securing, monitoring, and managing APIs.

**Q2. What is an API Gateway?**

An API Gateway receives client requests and routes them to the appropriate backend service.

**Q3. What is the purpose of a subscription key?**

It identifies an API subscription and can be used to control access to APIs.

**Q4. What is rate limiting?**

Rate limiting controls how many requests a consumer can make within a specified period.

**Q5. What is the difference between rate limiting and quota?**

Rate limiting controls request frequency, while quotas control total usage over a defined period.

**Q6. What is a Developer Portal?**

It is a portal where API consumers can discover APIs, read documentation, and test available services.

**Q7. What is an API policy?**

An API policy defines rules that modify or control request and response processing.

**Q8. Why is API versioning important?**

It allows APIs to evolve while maintaining compatibility with existing consumers.

**Q9. Can APIM integrate with Azure Monitor?**

Yes. APIM can provide monitoring and diagnostic information through Azure monitoring services.

**Q10. What does HTTP 429 mean?**

HTTP 429 means Too Many Requests. It commonly occurs when a rate limit is exceeded.

## 17. Future Practical Lab

In a future practical lab, we will:

1. Create a sample ASP.NET Core Web API.
2. Deploy the backend API to Azure.
3. Create an Azure API Management instance.
4. Import the API definition.
5. Configure a subscription key.
6. Apply a rate-limiting policy.
7. Test API requests.
8. Monitor API responses and failures.
9. Integrate API deployment with CI/CD.

**Cost Warning:** Azure API Management pricing varies significantly by tier and configuration. Some tiers can have substantial hourly costs. Check current pricing before deployment and remove paid resources after practice.

## 18. Summary

Azure API Management is an important service for managing APIs in enterprise cloud environments.

A DevOps Engineer should understand:

- API Gateway architecture.
- API authentication and authorization.
- Subscription keys.
- Rate limiting and quotas.
- API policies.
- API versioning.
- API monitoring.
- CI/CD integration.

These concepts are useful for Azure DevOps Engineer, Cloud Engineer, and DevOps Engineer roles.
