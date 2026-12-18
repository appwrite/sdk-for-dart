part of '../../models.dart';

/// Function
class Func implements Model {
  /// Function ID.
  final String $id;

  /// Function creation date in ISO 8601 format.
  final String $createdAt;

  /// Function update date in ISO 8601 format.
  final String $updatedAt;

  /// Execution permissions.
  final List<String> execute;

  /// Function name.
  final String name;

  /// Optional description for the function.
  final String description;

  /// Function enabled.
  final bool enabled;

  /// Is the function deployed with the latest configuration? This is set to false if you&#039;ve changed an environment variables, entrypoint, commands, or other settings that needs redeploy to be applied. When the value is false, redeploy the function to update it with the latest configuration.
  final bool live;

  /// When disabled, executions will exclude logs and errors, and will be slightly faster.
  final bool logging;

  /// Function execution and build runtime.
  final String runtime;

  /// How many days to keep the non-active deployments before they will be automatically deleted.
  final int deploymentRetention;

  /// Function&#039;s active deployment ID.
  final String deploymentId;

  /// Active deployment creation date in ISO 8601 format.
  final String deploymentCreatedAt;

  /// Function&#039;s latest deployment ID.
  final String latestDeploymentId;

  /// Latest deployment creation date in ISO 8601 format.
  final String latestDeploymentCreatedAt;

  /// Status of latest deployment. Possible values are &quot;waiting&quot;, &quot;processing&quot;, &quot;building&quot;, &quot;ready&quot;, and &quot;failed&quot;.
  final String latestDeploymentStatus;

  /// Allowed permission scopes.
  final List<String> scopes;

  /// Function variables.
  final List<Variable> vars;

  /// Function trigger events.
  final List<String> events;

  /// Function execution schedule in CRON format.
  final String schedule;

  /// Minutes between scheduled executions. 0 when the function has no interval.
  final int? interval;

  /// Function execution timeout in seconds.
  final int timeout;

  /// The entrypoint file used to execute the deployment.
  final String entrypoint;

  /// The build command used to build the deployment.
  final String commands;

  /// Web framework the function runs, such as `express`. Empty for a function written for the Appwrite runtime.
  final String framework;

  /// Version of Open Runtimes used for the function.
  final String version;

  /// Function VCS (Version Control System) installation id.
  final String installationId;

  /// VCS (Version Control System) Repository ID
  final String providerRepositoryId;

  /// VCS (Version Control System) branch name
  final String providerBranch;

  /// Path to function in VCS (Version Control System) repository
  final String providerRootDirectory;

  /// Is VCS (Version Control System) connection is in silent mode? When in silence mode, no comments will be posted on the repository pull or merge requests
  final bool providerSilentMode;

  /// Whether a build summary is posted on pull requests. Commit statuses are still reported when disabled.
  final bool providerComments;

  /// Whether pushes that match the branch and path rules are deployed automatically.
  final bool providerDeployments;

  /// Whether the build status is reported on each commit.
  final bool providerStatuses;

  /// List of branch name patterns that trigger automatic deployments. Supports glob wildcards. Empty list deploys on all branches.
  final List<String> providerBranches;

  /// List of file path patterns that trigger automatic deployments. Supports glob wildcards. Empty list deploys on all file changes.
  final List<String> providerPaths;

  /// Machine specification for deployment builds.
  final String buildSpecification;

  /// Machine specification for executions.
  final String runtimeSpecification;

  /// Whether inbound email (SMTP) may trigger this function. Opt-in; default is false. When disabled, recipients for this function are rejected.
  final bool emailEnabled;

  Func({
    required this.$id,
    required this.$createdAt,
    required this.$updatedAt,
    required this.execute,
    required this.name,
    required this.description,
    required this.enabled,
    required this.live,
    required this.logging,
    required this.runtime,
    required this.deploymentRetention,
    required this.deploymentId,
    required this.deploymentCreatedAt,
    required this.latestDeploymentId,
    required this.latestDeploymentCreatedAt,
    required this.latestDeploymentStatus,
    required this.scopes,
    required this.vars,
    required this.events,
    required this.schedule,
    this.interval,
    required this.timeout,
    required this.entrypoint,
    required this.commands,
    required this.framework,
    required this.version,
    required this.installationId,
    required this.providerRepositoryId,
    required this.providerBranch,
    required this.providerRootDirectory,
    required this.providerSilentMode,
    required this.providerComments,
    required this.providerDeployments,
    required this.providerStatuses,
    required this.providerBranches,
    required this.providerPaths,
    required this.buildSpecification,
    required this.runtimeSpecification,
    required this.emailEnabled,
  });
  factory Func.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      '\$createdAt': "",
      '\$updatedAt': "",
      'execute': [],
      'name': "",
      'description': "",
      'enabled': true,
      'live': true,
      'logging': true,
      'runtime': "",
      'deploymentRetention': 0,
      'deploymentId': "",
      'deploymentCreatedAt': "",
      'latestDeploymentId': "",
      'latestDeploymentCreatedAt': "",
      'latestDeploymentStatus': "",
      'scopes': [],
      'vars': [],
      'events': [],
      'schedule': "",
      'timeout': 15,
      'entrypoint': "",
      'commands': "",
      'framework': "",
      'version': "v5",
      'installationId': "",
      'providerRepositoryId': "",
      'providerBranch': "",
      'providerRootDirectory': "",
      'providerSilentMode': false,
      'providerComments': true,
      'providerDeployments': true,
      'providerStatuses': true,
      'providerBranches': [],
      'providerPaths': [],
      'buildSpecification': "s-1vcpu-512mb",
      'runtimeSpecification': "s-1vcpu-512mb",
      'emailEnabled': false,
      ...map,
    };

    return Func(
      $id: map['\$id'].toString(),
      $createdAt: map['\$createdAt'].toString(),
      $updatedAt: map['\$updatedAt'].toString(),
      execute: List.from(map['execute'] ?? []),
      name: map['name'].toString(),
      description: map['description'].toString(),
      enabled: map['enabled'],
      live: map['live'],
      logging: map['logging'],
      runtime: map['runtime'].toString(),
      deploymentRetention: map['deploymentRetention'],
      deploymentId: map['deploymentId'].toString(),
      deploymentCreatedAt: map['deploymentCreatedAt'].toString(),
      latestDeploymentId: map['latestDeploymentId'].toString(),
      latestDeploymentCreatedAt: map['latestDeploymentCreatedAt'].toString(),
      latestDeploymentStatus: map['latestDeploymentStatus'].toString(),
      scopes: List.from(map['scopes'] ?? []),
      vars: List<Variable>.from(
        map['vars'].map((p) => Variable.fromMap(p)),
      ),
      events: List.from(map['events'] ?? []),
      schedule: map['schedule'].toString(),
      interval: map['interval'],
      timeout: map['timeout'],
      entrypoint: map['entrypoint'].toString(),
      commands: map['commands'].toString(),
      framework: map['framework'].toString(),
      version: map['version'].toString(),
      installationId: map['installationId'].toString(),
      providerRepositoryId: map['providerRepositoryId'].toString(),
      providerBranch: map['providerBranch'].toString(),
      providerRootDirectory: map['providerRootDirectory'].toString(),
      providerSilentMode: map['providerSilentMode'],
      providerComments: map['providerComments'],
      providerDeployments: map['providerDeployments'],
      providerStatuses: map['providerStatuses'],
      providerBranches: List.from(map['providerBranches'] ?? []),
      providerPaths: List.from(map['providerPaths'] ?? []),
      buildSpecification: map['buildSpecification'].toString(),
      runtimeSpecification: map['runtimeSpecification'].toString(),
      emailEnabled: map['emailEnabled'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "\$createdAt": $createdAt,
      "\$updatedAt": $updatedAt,
      "execute": execute,
      "name": name,
      "description": description,
      "enabled": enabled,
      "live": live,
      "logging": logging,
      "runtime": runtime,
      "deploymentRetention": deploymentRetention,
      "deploymentId": deploymentId,
      "deploymentCreatedAt": deploymentCreatedAt,
      "latestDeploymentId": latestDeploymentId,
      "latestDeploymentCreatedAt": latestDeploymentCreatedAt,
      "latestDeploymentStatus": latestDeploymentStatus,
      "scopes": scopes,
      "vars": vars.map((p) => p.toMap()).toList(),
      "events": events,
      "schedule": schedule,
      "interval": interval,
      "timeout": timeout,
      "entrypoint": entrypoint,
      "commands": commands,
      "framework": framework,
      "version": version,
      "installationId": installationId,
      "providerRepositoryId": providerRepositoryId,
      "providerBranch": providerBranch,
      "providerRootDirectory": providerRootDirectory,
      "providerSilentMode": providerSilentMode,
      "providerComments": providerComments,
      "providerDeployments": providerDeployments,
      "providerStatuses": providerStatuses,
      "providerBranches": providerBranches,
      "providerPaths": providerPaths,
      "buildSpecification": buildSpecification,
      "runtimeSpecification": runtimeSpecification,
      "emailEnabled": emailEnabled,
    };
  }
}
