using './main.bicep'

// Microsoft Entra security group object IDs
param developersGroupId = 'YOUR-DEVELOPERS-GROUP-ID'
param itOperationsGroupId = 'YOUR-IT-OPERATIONS-GROUP-ID'
param auditorsGroupId = 'YOUR-AUDITORS-GROUP-ID'

// Azure RBAC role assignment GUIDs
param developersDevAssignmentId = 'YOUR-ASSIGNMENT-GUID'
param developersProdAssignmentId = 'YOUR-ASSIGNMENT-GUID'
param itOperationsAssignmentId = 'YOUR-ASSIGNMENT-GUID'
param auditorsAssignmentId = 'YOUR-ASSIGNMENT-GUID'

// Budget configuration
param budgetContactEmail = 'admin@example.com'
param budgetStartDate = '2026-12-01T00:00:00Z'
param budgetEndDate = '2027-12-01T00:00:00Z'
