# 1. Create the Rego policy definition
resource "msgraph_resource_action" "authorization_policy_definition" {
  resource_url = "admin/resourcePolicy/definitions"
  api_version  = "beta"
  method       = "POST"
  when         = "apply"

  body = {
    uniqueName = "protect_authorization_policy"

    rule = {
      policy = file("${path.module}/protect_authorization_policy.rego")
    }
  }

  response_export_values = {
    unique_name = "uniqueName"
    version     = "version"
  }
}

# 2. Assign the policy to the tenant
resource "msgraph_resource_action" "authorization_policy_assignment" {
  resource_url = "admin/resourcePolicy/assignments"
  api_version  = "beta"
  method       = "POST"
  when         = "apply"

  body = {
    uniqueName      = "Protect_Tenant_Authorization_Policy_Assignment"
    isEnabled       = true
    scope           = "/"
    enforcementMode = "enforce"

    assignedPolicy = {
      "@odata.type"    = "#microsoft.graph.policyDefinitionReference"
      policyUniqueName = msgraph_resource_action.authorization_policy_definition.output.unique_name
      version          = msgraph_resource_action.authorization_policy_definition.output.version
    }
  }

  response_export_values = {
    unique_name      = "uniqueName"
    enforcement_mode = "enforcementMode"
  }
}

# 3. Outputs
output "policy_definition" {
  value = msgraph_resource_action.authorization_policy_definition.output
}

output "policy_assignment" {
  value = msgraph_resource_action.authorization_policy_assignment.output
}
