# Deployment Strategies in DevOps

## 1. What Is a Deployment Strategy?

A deployment strategy is a planned approach for releasing a new version of an application into an environment.

It helps teams deploy applications safely while minimizing downtime and deployment risks.

## 2. Why Are Deployment Strategies Important?

Deployment strategies help organizations:

- Reduce application downtime.
- Minimize deployment risks.
- Release application updates safely.
- Roll back failed deployments.
- Improve application availability.
- Maintain a better user experience.

## 3. Common Deployment Strategies

### 1. Recreate Deployment

In a Recreate deployment, the existing application version is stopped before the new version starts.

**Workflow:**

```text
Stop Old Version
       |
       v
Deploy New Version
       |
       v
Start New Version
```

**Advantages:**
- Simple to implement.
- Easy to manage.

**Disadvantages:**
- Application downtime occurs.
- Not suitable for applications requiring continuous availability.

### 2. Rolling Deployment

A Rolling deployment gradually replaces old application instances with new ones.

**Workflow:**

```text
Old Version Running
        |
        v
Update Instance 1
        |
        v
Update Instance 2
        |
        v
Update Remaining Instances
        |
        v
All Instances on New Version
```

**Advantages:**
- Reduces downtime.
- Gradual application updates.
- Suitable for multiple application instances.

**Disadvantages:**
- Old and new versions may run simultaneously.
- Requires compatibility between versions.

### 3. Blue-Green Deployment

Blue-Green deployment uses two separate environments:

- Blue: Current production environment.
- Green: New application environment.

The new version is deployed to Green and tested before traffic is switched from Blue to Green.

**Workflow:**

```text
Blue Environment
(Current Version)
        |
        v
Green Environment
(New Version)
        |
        v
Testing and Validation
        |
        v
Switch Production Traffic
        |
        v
Green Becomes Production
```

**Advantages:**
- Fast traffic switching.
- Easier rollback.
- Testing before production traffic is switched.

**Disadvantages:**
- May require additional infrastructure.
- Database compatibility needs careful planning.

### 4. Canary Deployment

Canary deployment releases a new application version to a small percentage of users first.

If everything works correctly, traffic is gradually increased.

**Workflow:**

```text
Deploy New Version
        |
        v
Send Small Traffic Percentage
        |
        v
Monitor Application
        |
        v
Increase Traffic Gradually
        |
        v
Complete Deployment
```

**Advantages:**
- Limits the impact of failures.
- Allows real-world validation.
- Supports gradual rollout.

**Disadvantages:**
- Requires traffic management.
- Monitoring and analysis are important.

### 5. A/B Testing Deployment

A/B testing sends different application versions to different user groups to compare their behavior or performance.

It is commonly used for product experiments and feature evaluation.

**Advantages:**
- Helps compare application features.
- Supports data-driven decisions.
- Useful for user experience experiments.

**Disadvantages:**
- Requires user segmentation.
- Needs reliable analytics.
- Not a replacement for deployment health checks.

## 4. Deployment Strategy Comparison

| Strategy | Downtime | Rollback | Complexity |
|---|---|---|---|
| Recreate | Usually yes | Requires redeployment | Low |
| Rolling | Usually minimal | Depends on rollout support | Medium |
| Blue-Green | Usually minimal during switch | Usually fast | Medium to High |
| Canary | Usually minimal | Gradual traffic rollback | High |
| A/B Testing | Usually minimal | Depends on routing | High |

Actual downtime and rollback behavior depend on application architecture and infrastructure.

## 5. Deployment Strategies in Azure

Azure provides services and features that support different deployment approaches.

Examples:

- Azure App Service Deployment Slots.
- Azure Kubernetes Service (AKS) rolling updates.
- Azure Front Door traffic routing.
- Azure Traffic Manager.
- Azure Load Balancer.

### Azure App Service Deployment Slots

Deployment slots allow applications to run in separate environments before switching production traffic.

Typical workflow:

1. Deploy the new version to a staging slot.
2. Test the application.
3. Verify application health.
4. Swap staging and production slots.
5. Monitor production.
6. Roll back if required.

## 6. Rollback Strategy

Rollback means returning an application to a previously working version after a failed deployment.

Common rollback approaches:

- Redeploy a previous application version.
- Switch traffic back to the previous environment.
- Roll back a Kubernetes deployment.
- Swap Azure App Service slots back.

Example Kubernetes command:

```bash
kubectl rollout undo deployment/myapp
```

Rollback should be tested and supported by a reliable release process.

Database changes require special attention because application rollback does not automatically reverse database migrations.

## 7. Deployment Best Practices

- Test changes before production deployment.
- Use health checks.
- Monitor application logs and metrics.
- Maintain versioned application artifacts.
- Plan rollback procedures.
- Use gradual deployment for high-risk releases.
- Validate database compatibility.
- Protect production environments.
- Maintain deployment records.

## 8. Interview Questions

**Q1. What is a deployment strategy?**

It is a planned method for releasing application updates safely.

**Q2. What is Rolling deployment?**

It gradually replaces old application instances with new ones.

**Q3. What is Blue-Green deployment?**

It maintains two environments and switches production traffic to the new environment after validation.

**Q4. What is Canary deployment?**

It releases a new version to a small percentage of users before expanding the rollout.

**Q5. What is the difference between Blue-Green and Canary deployment?**

Blue-Green switches traffic between two environments, while Canary gradually increases traffic to the new version.

**Q6. What is rollback?**

Rollback restores a previously working application version after a failed release.

**Q7. What are Azure Deployment Slots?**

They are separate Azure App Service environments that support testing and controlled production swaps.

## 9. Practical Lab Roadmap

Later, practice these tasks:

1. Deploy an application using a basic deployment pipeline.
2. Understand rolling deployment behavior.
3. Create staging and production slots in Azure App Service.
4. Deploy a new version to staging.
5. Test and swap deployment slots.
6. Monitor application health after deployment.
7. Practice rollback.
8. Understand canary deployment concepts using traffic routing.

**Cost note:** Azure App Service plans and traffic-management services may incur charges. Check pricing and clean up unused resources after practice.

---

## Summary

Deployment strategies help DevOps Engineers release applications safely and reliably.

You should understand Recreate, Rolling, Blue-Green, Canary, A/B Testing, and Rollback strategies.
