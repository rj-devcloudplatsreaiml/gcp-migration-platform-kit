# Discovery & MongoDB Cutover Checklist (staging, uat, prod)

- [ ] Confirm environment is strictly `staging`, `uat`, or `prod`.
- [ ] Record source collection document counts and index definitions before cutover.
- [ ] Verify replication / sync status and low lag before pausing source writes during the cutover window.
- [ ] Validate target collection document counts and spot-check key application queries after cutover.
- [ ] Confirm AWS Marketplace Elasticsearch connectivity and `aws-es-credentials-<env>` access from the target workload.
