part of '../../models.dart';

/// Rule
class ProxyRule implements Model {
  /// Rule ID.
  final String $id;

  /// Rule creation date in ISO 8601 format.
  final String $createdAt;

  /// Rule update date in ISO 8601 format.
  final String $updatedAt;

  /// Domain name.
  final String domain;

  /// Action definition for the rule. Possible values are &quot;api&quot;, &quot;deployment&quot;, or &quot;redirect&quot;
  final String type;

  /// Defines how the rule was created. Possible values are &quot;manual&quot; or &quot;deployment&quot;
  final String trigger;

  /// URL to redirect to. Used if type is &quot;redirect&quot;
  final String redirectUrl;

  /// Status code to apply during redirect. Used if type is &quot;redirect&quot;
  final int redirectStatusCode;

  /// ID of deployment. Used if type is &quot;deployment&quot;
  final String deploymentId;

  /// Type of deployment resource: function, site, dedicatedDatabase, or sandbox.
  final enums.ProxyRuleDeploymentResourceType? deploymentResourceType;

  /// ID of deployment&#039;s resource (site or function ID). Used if type is &quot;deployment&quot;
  final String deploymentResourceId;

  /// Name of Git branch that updates rule. Used if type is &quot;deployment&quot;
  final String deploymentVcsProviderBranch;

  /// Domain verification status. Possible values are &quot;unverified&quot;, &quot;verifying&quot;, &quot;verified&quot;
  final enums.ProxyRuleStatus status;

  /// Logs from rule verification or certificate generation. Certificate generation logs are prioritized if both are available.
  final String logs;

  /// Certificate auto-renewal date in ISO 8601 format.
  final String renewAt;

  /// Certificate expiry date in ISO 8601 format. Empty when unknown or not checked yet.
  final String expireAt;

  /// Certificate status, as last reported by the certificate provider. Possible values are &quot;pending&quot;, &quot;processing&quot;, &quot;issued&quot;, &quot;renewing&quot;, &quot;expiring&quot;, &quot;blocked&quot;, &quot;failed&quot;, or &quot;unknown&quot;. &quot;expiring&quot; means the certificate expires soon, or has already expired, and the provider has not renewed it yet, &quot;blocked&quot; means the provider waits on a DNS record from the domain owner, and &quot;failed&quot; means the provider stopped trying or the last issuance or renewal attempt failed. Empty until the certificate is next checked.
  final String certificateStatus;

  /// DNS records the domain was last verified against, with what DNS returned for each. The CAA record, when listed, is required. CNAME, A and AAAA records are alternatives: the domain is verified when any one of them is. A TXT ownership record is listed once another project tried to add the domain: while it is required, the domain verifies only when the TXT record also resolves to this project. Empty until the domain is first checked.
  final List<ProxyRuleRecord>? records;

  /// Ingress protocol for the rule.
  final enums.ProxyRuleProtocol protocol;

  ProxyRule({
    required this.$id,
    required this.$createdAt,
    required this.$updatedAt,
    required this.domain,
    required this.type,
    required this.trigger,
    required this.redirectUrl,
    required this.redirectStatusCode,
    required this.deploymentId,
    this.deploymentResourceType,
    required this.deploymentResourceId,
    required this.deploymentVcsProviderBranch,
    required this.status,
    required this.logs,
    required this.renewAt,
    required this.expireAt,
    required this.certificateStatus,
    this.records,
    required this.protocol,
  });
  factory ProxyRule.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      '\$createdAt': "",
      '\$updatedAt': "",
      'domain': "",
      'type': "",
      'trigger': "",
      'redirectUrl': "",
      'redirectStatusCode': 301,
      'deploymentId': "",
      'deploymentResourceId': "",
      'deploymentVcsProviderBranch': "",
      'status': "unverified",
      'logs': "",
      'expireAt': "",
      'certificateStatus': "",
      'protocol': "http",
      ...map,
    };

    return ProxyRule(
      $id: map['\$id'].toString(),
      $createdAt: map['\$createdAt'].toString(),
      $updatedAt: map['\$updatedAt'].toString(),
      domain: map['domain'].toString(),
      type: map['type'].toString(),
      trigger: map['trigger'].toString(),
      redirectUrl: map['redirectUrl'].toString(),
      redirectStatusCode: map['redirectStatusCode'],
      deploymentId: map['deploymentId'].toString(),
      deploymentResourceType: map['deploymentResourceType'] != null
          ? enums.ProxyRuleDeploymentResourceType.values.firstWhere(
              (e) => e.value == map['deploymentResourceType'],
            )
          : null,
      deploymentResourceId: map['deploymentResourceId'].toString(),
      deploymentVcsProviderBranch:
          map['deploymentVcsProviderBranch'].toString(),
      status: enums.ProxyRuleStatus.values.firstWhere(
        (e) => e.value == map['status'],
      ),
      logs: map['logs'].toString(),
      renewAt: map['renewAt'].toString(),
      expireAt: map['expireAt'].toString(),
      certificateStatus: map['certificateStatus'].toString(),
      records: map['records'] != null
          ? List<ProxyRuleRecord>.from(
              map['records'].map((p) => ProxyRuleRecord.fromMap(p)),
            )
          : null,
      protocol: enums.ProxyRuleProtocol.values.firstWhere(
        (e) => e.value == map['protocol'],
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "\$createdAt": $createdAt,
      "\$updatedAt": $updatedAt,
      "domain": domain,
      "type": type,
      "trigger": trigger,
      "redirectUrl": redirectUrl,
      "redirectStatusCode": redirectStatusCode,
      "deploymentId": deploymentId,
      "deploymentResourceType": deploymentResourceType?.value,
      "deploymentResourceId": deploymentResourceId,
      "deploymentVcsProviderBranch": deploymentVcsProviderBranch,
      "status": status.value,
      "logs": logs,
      "renewAt": renewAt,
      "expireAt": expireAt,
      "certificateStatus": certificateStatus,
      "records": records?.map((p) => p.toMap()).toList(),
      "protocol": protocol.value,
    };
  }
}
