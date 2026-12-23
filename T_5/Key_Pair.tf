resource "aws_key_pair" "Bird-Key" {
  key_name   = "Bird-Key"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILaCdVXWTyyJJrFptzCTh84iIq04vSzwHT7rXcQH+Vql USER@MSI"
}

