resource "aws_db_parameter_group" "strict" {
  family = "mysql8.0"

  parameter {
    name  = "require_secure_transport"
    value = "ON"
  }

  parameter {
    name  = "max_user_connections"
    value = "100"
  }
}

resource "random_password" "auth_user" {
  length  = 32
  special = true
}
