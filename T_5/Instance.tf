resource "aws_instance" "test" {
  ami                    = var.amiID[var.region]
  instance_type          = "t3.micro"
  key_name               = "Bird-Key"
  vpc_security_group_ids = [aws_security_group.Bird-Sg.id]
  availability_zone      = var.zone1

  tags = {
    Name    = "Bird-Instance"
    Project = "Bird"
  }

  provisioner "file" { # This provisioner copies the web.sh script to the instance
    source      = "web.sh"
    destination = "/tmp/web.sh"
  }

  connection { # This connection block specifies how to connect to the instance for provisioning. 
    type        = "ssh"
    user        = var.webuser
    private_key = file("BirdKey")
    host        = self.public_ip
  }

  provisioner "remote-exec" { # This provisioner runs the web.sh script on the instance after it has been copied over.
    inline = [
      "chmod +x /tmp/web.sh",
      "sudo /tmp/web.sh"
    ]
  }

  provisioner "local-exec" { # This provisioner runs a local command after the instance is created. It writes the private IP of the instance to a file named private_ip.txt on the local machine.

    command = "echo ${aws_instance.test.private_ip} >> private_ip.txt"

  }

}

resource "aws_ec2_instance_state" "test" {
  instance_id = aws_instance.test.id
  state       = "running"
}

output "WebPublicIP" {
  description = "The public IP of the Ubuntu instance"
  value       = aws_instance.test.public_ip
}
output "WebPrivateIP" {
  description = "The private IP of the Ubuntu instance"
  value       = aws_instance.test.private_ip
}




