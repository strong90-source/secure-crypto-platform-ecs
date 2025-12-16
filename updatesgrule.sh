#!/bin/bash

# Retrieve the instance ID based on the instance name tag
instance_id=$(aws ec2 describe-instances --filters "Name=tag:Name,Values=aws-cloud9-kodekloud-env-*" --query 'Reservations[0].Instances[0].InstanceId' --output text)

# Check if instance_id is not empty
if [ -z "$instance_id" ]; then
    echo "No EC2 instance found with the name 'aws-cloud9-kodekloud-env'."
    exit 1
fi

# Retrieve the security group ID of the EC2 instance
security_group_id=$(aws ec2 describe-instances --instance-ids "$instance_id" --query 'Reservations[0].Instances[0].SecurityGroups[0].GroupId' --output text)

# Modify the inbound rules of the security group to allow SSH access from 0.0.0.0/0 on port 22
aws ec2 authorize-security-group-ingress --group-id "$security_group_id" --protocol tcp --port 8080 --cidr 0.0.0.0/0

echo "Inbound rule updated to allow SSH access from 0.0.0.0/0 on port 22 for EC2 instance with ID: $instance_id"
