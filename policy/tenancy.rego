# Rules about the Terraform files themselves, run by conftest on every pull request. Owned by the platform team.
package main

import rego.v1

# Teams get RoleBindings inside their namespace. Nothing in this repo may bind cluster-wide.
deny contains msg if {
	some type in ["kubernetes_cluster_role_binding", "kubernetes_cluster_role_binding_v1"]
	some name, _ in input.resource[type]
	msg := sprintf("%s.%s: cluster-wide bindings are not allowed in this repo", [type, name])
}

# State must be locked.
deny contains msg if {
	some backend in input.terraform[_].backend.s3
	not backend.use_lockfile
	msg := "backend \"s3\" must set use_lockfile = true"
}
