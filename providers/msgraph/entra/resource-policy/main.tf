resource "msgraph_resource_action" "block_ca_policies_deletion" {
  resource_url = "admin/resourcePolicy/assignments/Block_CA_Policies_Deletion"
  api_version  = "beta"
  method       = "PATCH"
  when         = "apply"

  headers = {
    Prefer = "create-if-missing"
  }

  body = {
    uniqueName      = "Block_CA_Policies_Deletion"
    isEnabled       = true
    scope           = "/"
    enforcementMode = "doNotEnforce"

    assignedPolicy = {
      "@odata.type"    = "#microsoft.graph.policyDefinitionReference"
      policyUniqueName = "ms_catalog_block_deletion_of_enabled_conditional_access_policies"
      version          = "1.0.0"
    }
  }
}
