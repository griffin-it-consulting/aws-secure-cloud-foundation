# Test that the alarm fires

In the AWS test of December 26, 2026 the alarm existed but stayed in `INSUFFICIENT_DATA`: nothing had produced rejected traffic. This procedure makes it fire. **It is prepared and tested locally. It has not run in AWS.** [Versión en español](PRUEBA-ALARMA.es.md)

## How it works

1. A temporary `t4g.nano` instance starts in the private application subnet, with the default-deny security group.
2. Every minute it tries 150 different ports on a private address. The security group rejects all of them.
3. VPC Flow Logs should store one `REJECT` record per port. The filter counts them.
4. The alarm changes to `ALARM` when a five-minute period has 100 or more.
5. After about 10 minutes the instance terminates itself, and the alarm should return to `OK`.

It has no public address, no key and no route to the Internet. It does not attack anything: the packets never leave the instance's network interface.

## Before you start

You need the Professional or Enterprise profile deployed, permission from the account owner and a temporary AWS session. The cost is one small instance and its disk for less than half an hour, plus the logs. Check current prices first.

## Run it

Check the filter with a sample record. This call creates nothing:

```sh
aws logs test-metric-filter --filter-pattern "[version, account_id, interface_id, srcaddr, dstaddr, srcport, dstport, protocol, packets, bytes, start, end, action = REJECT, log_status = OK]" \
  --log-event-messages "2 000000000000 eni-00112233 10.41.0.70 10.41.0.250 40000 20001 6 1 60 1766750000 1766750060 REJECT OK"
```

Take the subnet and security group from `terraform output network`. Then start the generator and watch the alarm:

```sh
terraform -chdir=tests/alarm init
terraform -chdir=tests/alarm apply -var account_id=ACCOUNT -var region=us-east-1 \
  -var subnet_id=APP_SUBNET -var security_group_id=APP_GROUP
python3 scripts/watch_alarm.py --alarm NAME-professional-rejected-flows --region us-east-1
terraform -chdir=tests/alarm destroy -var account_id=ACCOUNT -var region=us-east-1 \
  -var subnet_id=APP_SUBNET -var security_group_id=APP_GROUP
```

`target_ip` must belong to the VPC. The default matches the Professional sample, `10.41.0.0/16`.

## Accept or reject

- [ ] `test-metric-filter` returns one match.
- [ ] The watcher ends with `"alarm_reached": true` and `"recovered": true`.
- [ ] If `alarm_topic_arn` is set, the notification arrives.
- [ ] The instance is `terminated` and `destroy` finishes.

If the alarm does not fire, look first for `REJECT` records in the flow log group. If they exist, review the filter. If not, review the subnet and the security group.
