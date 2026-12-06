package graph.protect_authorization_policy["1.0.0"]

__metadata__ := {
    "title": "Protect Tenant Creation Permission",
    "description": "Prevent enabling tenant creation for default users.",
    "category": "identityAndTenant",
    "selector": {
        "resourceName": "microsoft.graph.authorizationPolicy",
        "operations": ["updateOrUpsert"]
    }
}

default deny := {
    "result": false,
    "reasons": []
}

deny := {
    "result": true,
    "reasons": [
        "Changing allowedToCreateTenants is prohibited by organizational security policy."
    ]
} if {
    permissions := object.get(input.resource, "defaultUserRolePermissions", {})
    object.get(permissions, "allowedToCreateTenants", null) != null
}
