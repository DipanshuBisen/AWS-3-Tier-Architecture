
# ==========================================
# TFLINT GLOBAL CONFIGURATION
# ==========================================

tflint {
  required_version = ">= 0.50"
}

# ==========================================
# TERRAFORM RULESET
# ==========================================

plugin "terraform" {
  enabled = true
  preset  = "recommended"
}

# ==========================================
# AWS RULESET
# ==========================================

plugin "aws" {
  enabled = true

  # Pin the AWS ruleset version after testing
  version = "0.40.0"

  source = "github.com/terraform-linters/tflint-ruleset-aws"
}

# ==========================================
# GENERAL CONFIGURATION
# ==========================================

config {
  format = "compact"
  force  = false

  call_module_type = "local"
}
