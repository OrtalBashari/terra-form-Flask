from flask import Flask, jsonify, send_from_directory
import boto3
import os

app = Flask(__name__, static_folder="static", static_url_path= "")

region = os.environ.get("AWS_REGION", "us-east-1")
asg = boto3.client("autoscaling", region_name=region)
ec2 = boto3.client("ec2", region_name=region)
elbv2 = boto3.client("elbv2", region_name=region)
ALB_NAME = "terraform-project-alb"

@app.route("/")
def index():
    return send_from_directory(app.static_folder, "ask-my-infra.html")

@app.route("/instances")
def get_instances():
    ASG_NAME = "terraform-project-asg"

    # Get ASG info
    asg_data = asg.describe_auto_scaling_groups(
        AutoScalingGroupNames=[ASG_NAME]
    )["AutoScalingGroups"][0]

    instance_ids = [i["InstanceId"] for i in asg_data["Instances"]]

    if not instance_ids:
        return jsonify({"instances": [], "message": "No instances running"}), 200

    # Get EC2 instance details only for ASG instances
    ec2_data = ec2.describe_instances(InstanceIds=instance_ids)

    instances = []
    for reservation in ec2_data["Reservations"]:
        for inst in reservation["Instances"]:
            instances.append({
                "instance_id": inst["InstanceId"],
                "instance_type": inst.get("InstanceType"),
                "state": inst["State"]["Name"],
                "availability_zone": inst["Placement"]["AvailabilityZone"],
                "private_ip": inst.get("PrivateIpAddress"),
                "public_ip": inst.get("PublicIpAddress")
            })

    return jsonify({
        "asg_name": ASG_NAME,
        "instance_count": len(instances),
        "instances": instances
    })

@app.route("/subnets")
def get_subnets():
    ASG_NAME = "terraform-project-asg"

    # Get ASG
    asg_data = asg.describe_auto_scaling_groups(
        AutoScalingGroupNames=[ASG_NAME]
    )["AutoScalingGroups"][0]

    subnet_ids = asg_data["VPCZoneIdentifier"].split(",")

    return jsonify({
        "asg_name": ASG_NAME,
        "subnet_count": len(subnet_ids),
        "subnets": subnet_ids
    })


@app.route("/alb-status")
def get_alb_status():
    # מחפש ALB לפי שם — מדויק ולא לוקח את הראשון בחשבון
    lbs = elbv2.describe_load_balancers(Names=[ALB_NAME])["LoadBalancers"]
    lb = lbs[0]

    # מביא את כל ה-Target Groups שמחוברים ל-ALB הזה
    tg_response = elbv2.describe_target_groups(LoadBalancerArn=lb["LoadBalancerArn"])
    target_group_arn = tg_response["TargetGroups"][0]["TargetGroupArn"]

    # HEALTH אמיתי
    health = elbv2.describe_target_health(TargetGroupArn=target_group_arn)
    health_details = health["TargetHealthDescriptions"]

    healthy = sum(
        1 for t in health_details
        if t["TargetHealth"]["State"] == "healthy"
    )
    unhealthy = sum(
        1 for t in health_details
        if t["TargetHealth"]["State"] != "healthy"
    )

    return jsonify({
        "load_balancer_name": lb["LoadBalancerName"],
        "state": lb["State"]["Code"],
        "type": lb["Type"],
        "scheme": lb["Scheme"],
        "vpc_id": lb["VpcId"],
        "target_group_arn": target_group_arn,
        "healthy_targets": healthy,
        "unhealthy_targets": unhealthy
    })




if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)
