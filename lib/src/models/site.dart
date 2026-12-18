part of '../../models.dart';

/// Site
class Site implements Model {
  /// Site ID.
  final String $id;

  /// Site creation date in ISO 8601 format.
  final String $createdAt;

  /// Site update date in ISO 8601 format.
  final String $updatedAt;

  /// Site name.
  final String name;

  /// Optional description for the site.
  final String description;

  /// Site enabled.
  final bool enabled;

  /// Is the site deployed with the latest configuration? This is set to false if you&#039;ve changed an environment variables, entrypoint, commands, or other settings that needs redeploy to be applied. When the value is false, redeploy the site to update it with the latest configuration.
  final bool live;

  /// When disabled, request logs will exclude logs and errors, and site responses will be slightly faster.
  final bool logging;

  /// Site framework.
  final String framework;

  /// How many days to keep the non-active deployments before they will be automatically deleted.
  final int deploymentRetention;

  /// Site&#039;s active deployment ID.
  final String deploymentId;

  /// Active deployment creation date in ISO 8601 format.
  final String deploymentCreatedAt;

  /// Screenshot of active deployment with light theme preference file ID.
  final String deploymentScreenshotLight;

  /// Screenshot of active deployment with dark theme preference file ID.
  final String deploymentScreenshotDark;

  /// Site&#039;s latest deployment ID.
  final String latestDeploymentId;

  /// Latest deployment creation date in ISO 8601 format.
  final String latestDeploymentCreatedAt;

  /// Status of latest deployment. Possible values are &quot;waiting&quot;, &quot;processing&quot;, &quot;building&quot;, &quot;ready&quot;, and &quot;failed&quot;.
  final String latestDeploymentStatus;

  /// Allowed permission scopes.
  final List<String> scopes;

  /// Site variables.
  final List<Variable> vars;

  /// Site request timeout in seconds.
  final int timeout;

  /// The install command used to install the site dependencies.
  final String installCommand;

  /// The build command used to build the site.
  final String buildCommand;

  /// Custom command to use when starting site runtime.
  final String startCommand;

  /// The directory where the site build output is located.
  final String outputDirectory;

  /// Site VCS (Version Control System) installation id.
  final String installationId;

  /// VCS (Version Control System) Repository ID
  final String providerRepositoryId;

  /// VCS (Version Control System) branch name
  final String providerBranch;

  /// Path to site in VCS (Version Control System) repository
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

  /// Machine specification for SSR executions.
  final String runtimeSpecification;

  /// Site build runtime.
  final String buildRuntime;

  /// Site framework adapter.
  final String adapter;

  /// Name of fallback file to use instead of 404 page. If null, Appwrite 404 page will be displayed.
  final String fallbackFile;

  /// Whether the analytics tracker is injected into pages served on the site&#039;s production domains.
  final bool analyticsEnabled;

  /// ID of the analytics property the site reports to. Kept when analytics is turned off, so turning it back on resumes the same property.
  final String analyticsPropertyId;

  Site({
    required this.$id,
    required this.$createdAt,
    required this.$updatedAt,
    required this.name,
    required this.description,
    required this.enabled,
    required this.live,
    required this.logging,
    required this.framework,
    required this.deploymentRetention,
    required this.deploymentId,
    required this.deploymentCreatedAt,
    required this.deploymentScreenshotLight,
    required this.deploymentScreenshotDark,
    required this.latestDeploymentId,
    required this.latestDeploymentCreatedAt,
    required this.latestDeploymentStatus,
    required this.scopes,
    required this.vars,
    required this.timeout,
    required this.installCommand,
    required this.buildCommand,
    required this.startCommand,
    required this.outputDirectory,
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
    required this.buildRuntime,
    required this.adapter,
    required this.fallbackFile,
    required this.analyticsEnabled,
    required this.analyticsPropertyId,
  });
  factory Site.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      '\$createdAt': "",
      '\$updatedAt': "",
      'name': "",
      'description': "",
      'enabled': true,
      'live': true,
      'logging': true,
      'framework': "",
      'deploymentRetention': 0,
      'deploymentId': "",
      'deploymentCreatedAt': "",
      'deploymentScreenshotLight': "",
      'deploymentScreenshotDark': "",
      'latestDeploymentId': "",
      'latestDeploymentCreatedAt': "",
      'latestDeploymentStatus': "",
      'scopes': [],
      'vars': [],
      'timeout': 15,
      'installCommand': "",
      'buildCommand': "",
      'startCommand': "",
      'outputDirectory': "",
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
      'buildRuntime': "",
      'analyticsEnabled': false,
      'analyticsPropertyId': "",
      ...map,
    };

    return Site(
      $id: map['\$id'].toString(),
      $createdAt: map['\$createdAt'].toString(),
      $updatedAt: map['\$updatedAt'].toString(),
      name: map['name'].toString(),
      description: map['description'].toString(),
      enabled: map['enabled'],
      live: map['live'],
      logging: map['logging'],
      framework: map['framework'].toString(),
      deploymentRetention: map['deploymentRetention'],
      deploymentId: map['deploymentId'].toString(),
      deploymentCreatedAt: map['deploymentCreatedAt'].toString(),
      deploymentScreenshotLight: map['deploymentScreenshotLight'].toString(),
      deploymentScreenshotDark: map['deploymentScreenshotDark'].toString(),
      latestDeploymentId: map['latestDeploymentId'].toString(),
      latestDeploymentCreatedAt: map['latestDeploymentCreatedAt'].toString(),
      latestDeploymentStatus: map['latestDeploymentStatus'].toString(),
      scopes: List.from(map['scopes'] ?? []),
      vars: List<Variable>.from(
        map['vars'].map((p) => Variable.fromMap(p)),
      ),
      timeout: map['timeout'],
      installCommand: map['installCommand'].toString(),
      buildCommand: map['buildCommand'].toString(),
      startCommand: map['startCommand'].toString(),
      outputDirectory: map['outputDirectory'].toString(),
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
      buildRuntime: map['buildRuntime'].toString(),
      adapter: map['adapter'].toString(),
      fallbackFile: map['fallbackFile'].toString(),
      analyticsEnabled: map['analyticsEnabled'],
      analyticsPropertyId: map['analyticsPropertyId'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "\$createdAt": $createdAt,
      "\$updatedAt": $updatedAt,
      "name": name,
      "description": description,
      "enabled": enabled,
      "live": live,
      "logging": logging,
      "framework": framework,
      "deploymentRetention": deploymentRetention,
      "deploymentId": deploymentId,
      "deploymentCreatedAt": deploymentCreatedAt,
      "deploymentScreenshotLight": deploymentScreenshotLight,
      "deploymentScreenshotDark": deploymentScreenshotDark,
      "latestDeploymentId": latestDeploymentId,
      "latestDeploymentCreatedAt": latestDeploymentCreatedAt,
      "latestDeploymentStatus": latestDeploymentStatus,
      "scopes": scopes,
      "vars": vars.map((p) => p.toMap()).toList(),
      "timeout": timeout,
      "installCommand": installCommand,
      "buildCommand": buildCommand,
      "startCommand": startCommand,
      "outputDirectory": outputDirectory,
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
      "buildRuntime": buildRuntime,
      "adapter": adapter,
      "fallbackFile": fallbackFile,
      "analyticsEnabled": analyticsEnabled,
      "analyticsPropertyId": analyticsPropertyId,
    };
  }
}
