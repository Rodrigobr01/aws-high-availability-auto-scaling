#!/usr/bin/env bash
set -euo pipefail
export AWS_PAGER=""
region="${AWS_REGION:-us-west-2}"
group="${1:-Lab Auto Scaling Group}"
command -v aws >/dev/null || { echo "Instale AWS CLI." >&2; exit 1; }
aws autoscaling describe-auto-scaling-groups --region "$region" --auto-scaling-group-names "$group" --query 'AutoScalingGroups[].{Name:AutoScalingGroupName,Desired:DesiredCapacity,Min:MinSize,Max:MaxSize,Instances:Instances[].{ID:InstanceId,State:LifecycleState,Health:HealthStatus}}' --output json
arns=$(aws autoscaling describe-auto-scaling-groups --region "$region" --auto-scaling-group-names "$group" --query 'AutoScalingGroups[].TargetGroupARNs[]' --output text)
if [[ -z "$arns" || "$arns" == "None" ]]; then echo "Nenhum target group encontrado." >&2; exit 2; fi
for arn in $arns; do
  aws elbv2 describe-target-health --region "$region" --target-group-arn "$arn" --output table
done
aws autoscaling describe-policies --region "$region" --auto-scaling-group-name "$group" --query 'ScalingPolicies[].{Name:PolicyName,Type:PolicyType,Enabled:Enabled}' --output table
