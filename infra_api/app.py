from flask import Flask, jsonify, send_from_directory
import boto3
import os

app = Flask(__name__, static_folder="static", static_url_path= "")

region = os.environ.get("AWS_REGION", "us-east-1")
asg = boto3.client("autoscaling", region_name=region)
ec2 = boto3.client("ec2", region_name=region)
elbv2 = boto3.client("elbv2", region_name=region)

@app.route("/")
def index():
    return send_from_directory(app.static_folder, "ask-my-infra.html")

@app.route("/instances")
def get_instances():
    response = asg.describe_auto_scaling_groups()
    group = response["AutoScalingGroups"][0]
    return jsonify({
        "asg": group["AutoScalingGroupName"],
        "instances_running": len(group["Instances"])
    })

@app.route("/subnets")
def get_subnets():
    response = ec2.describe_subnets()
    subnets = [s["SubnetId"] for s in response["Subnets"]]
    return jsonify({"subnets": subnets})

@app.route("/alb-status")
def get_alb_status():
    response = elbv2.describe_load_balancers()
    lb = response["LoadBalancers"][0]
    return jsonify({"alb_state": lb["State"]["Code"]})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)
