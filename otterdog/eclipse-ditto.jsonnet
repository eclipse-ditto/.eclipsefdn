local orgs = import 'vendor/otterdog-defaults/otterdog-defaults.libsonnet';

orgs.newOrg('iot.ditto', 'eclipse-ditto') {
  settings+: {
    description: "",
    name: "Eclipse Ditto™",
    web_commit_signoff_required: false,
    workflows+: {
      actions_can_approve_pull_request_reviews: false,
      default_workflow_permissions: "write",
    },
  },
  webhooks+: [
    orgs.newOrgWebhook('https://ci.eclipse.org/ditto/github-webhook/') {
      content_type: "json",
      events+: [
        "pull_request",
        "push"
      ],
    },
  ],
  _repositories+:: [
    orgs.newRepo('ditto') {
      allow_merge_commit: true,
      allow_rebase_merge: false,
      default_branch: "main",
      delete_branch_on_merge: false,
      dependabot_security_updates_enabled: true,
      description: "Eclipse Ditto™: Digital Twin framework of Eclipse IoT - main repository",
      gh_pages_build_type: "legacy",
      gh_pages_source_branch: "gh-pages",
      gh_pages_source_path: "/",
      has_discussions: true,
      has_wiki: false,
      homepage: "https://eclipse.dev/ditto/",
      private_vulnerability_reporting_enabled: true,
      topics+: [
        "digital-shadow",
        "digital-twin",
        "digital-twins",
        "ditto",
        "eclipse-ditto",
        "eclipseiot",
        "hacktoberfest",
        "internet-of-things",
        "iot",
        "java",
        "javascript",
        "mongodb",
        "w3c",
        "web-of-things",
        "wot"
      ],
      web_commit_signoff_required: false,
      workflows+: {
        default_workflow_permissions: "write",
      },
      secrets: [
        orgs.newRepoSecret('DOCKER_HUB_TOKEN') {
          value: "pass:bots/iot.ditto/dockerhub/api-token",
        },
      ],
      environments: [
        orgs.newEnvironment('github-pages'),
      ],
    },
    orgs.newRepo('ditto-benchmark-tool') {
      allow_merge_commit: true,
      allow_rebase_merge: false,
      default_branch: "main",
      delete_branch_on_merge: false,
      dependabot_security_updates_enabled: true,
      description: "Eclipse Ditto™: Digital Twin framework - Benchmark tool",
      has_wiki: false,
      homepage: "https://eclipse.dev/ditto/",
      private_vulnerability_reporting_enabled: true,
      topics+: [
        "benchmark",
        "eclipse-ditto",
        "nodejs"
      ],
      web_commit_signoff_required: false,
      workflows+: {
        default_workflow_permissions: "write",
      },
    },
    orgs.newRepo('ditto-clients') {
      allow_merge_commit: true,
      allow_rebase_merge: false,
      default_branch: "main",
      delete_branch_on_merge: false,
      dependabot_security_updates_enabled: true,
      description: "Eclipse Ditto™: Digital Twin framework - Client SDKs for Java and JavaScript",
      has_wiki: false,
      homepage: "https://eclipse.org/ditto",
      private_vulnerability_reporting_enabled: true,
      topics+: [
        "client-sdks",
        "ditto-clients",
        "eclipse-ditto",
        "hacktoberfest",
        "java",
        "typescript"
      ],
      web_commit_signoff_required: false,
      workflows+: {
        default_workflow_permissions: "write",
      },
    },
    orgs.newRepo('ditto-clients-golang') {
      allow_merge_commit: true,
      allow_update_branch: false,
      archived: true,
      default_branch: "master",
      delete_branch_on_merge: false,
      description: "Eclipse Ditto™: Digital Twin framework - Client SDK for Golang",
      homepage: "https://eclipse.org/ditto/",
      topics+: [
        "client-sdk",
        "eclipse-ditto",
        "golang",
        "golang-library"
      ],
      web_commit_signoff_required: false,
      workflows+: {
        default_workflow_permissions: "write",
      },
    },
    orgs.newRepo('ditto-clients-python') {
      allow_merge_commit: true,
      allow_update_branch: false,
      archived: true,
      default_branch: "master",
      delete_branch_on_merge: false,
      description: "Eclipse Ditto™: Digital Twin framework - Client SDK for Python",
      homepage: "https://eclipse.org/ditto/",
      topics+: [
        "client-sdk",
        "eclipse-ditto",
        "python",
        "python-library"
      ],
      web_commit_signoff_required: false,
      workflows+: {
        default_workflow_permissions: "write",
      },
    },
    orgs.newRepo('ditto-examples') {
      allow_merge_commit: true,
      allow_update_branch: false,
      default_branch: "main",
      delete_branch_on_merge: false,
      dependabot_security_updates_enabled: true,
      description: "Eclipse Ditto™: Digital Twin framework - Examples",
      gh_pages_build_type: "legacy",
      gh_pages_source_branch: "main",
      gh_pages_source_path: "/",
      has_projects: false,
      has_wiki: false,
      homepage: "https://eclipse.org/ditto",
      private_vulnerability_reporting_enabled: true,
      topics+: [
        "eclipse-ditto",
        "examples",
        "hacktoberfest",
        "java"
      ],
      web_commit_signoff_required: false,
      workflows+: {
        default_workflow_permissions: "write",
      },
      environments: [
        orgs.newEnvironment('github-pages'),
      ],
    },
    orgs.newRepo('ditto-mcp') {
      allow_merge_commit: true,
      allow_rebase_merge: false,
      default_branch: "main",
      delete_branch_on_merge: false,
      dependabot_security_updates_enabled: true,
      description: "Eclipse Ditto™: Digital Twin framework - Model Context Protocol (MCP) server",
      has_wiki: false,
      homepage: "https://eclipse.dev/ditto/",
      private_vulnerability_reporting_enabled: true,
      topics+: [
        "eclipse-ditto",
        "mcp",
        "model-context-protocol",
        "nodejs"
      ],
      web_commit_signoff_required: false,
      workflows+: {
        default_workflow_permissions: "write",
      },
    },
    orgs.newRepo('ditto-testing') {
      allow_merge_commit: true,
      delete_branch_on_merge: false,
      description: "Eclipse Ditto™: Digital Twin framework - Testing repository",
      has_wiki: false,
      homepage: "",
      private_vulnerability_reporting_enabled: true,
      web_commit_signoff_required: false,
      workflows+: {
        default_workflow_permissions: "write",
      },
    },
    orgs.newRepo('ditto-website') {
      allow_merge_commit: true,
      allow_update_branch: false,
      default_branch: "master",
      delete_branch_on_merge: false,
      description: "Eclipse Ditto™: Digital Twin framework - Static website",
      homepage: "https://eclipse.org/ditto/",
      web_commit_signoff_required: false,
      workflows+: {
        enabled: false,
      },
    },
    orgs.newRepo('ditto-wot-tooling') {
      private_vulnerability_reporting_enabled: true,
    },
    orgs.newRepo('dittoctl') {
      allow_merge_commit: true,
      allow_rebase_merge: false,
      default_branch: "main",
      delete_branch_on_merge: false,
      dependabot_security_updates_enabled: true,
      description: "Eclipse Ditto™: Digital Twin framework - Command line tool (dittoctl)",
      has_wiki: false,
      homepage: "https://eclipse.dev/ditto/",
      topics+: [
        "cli",
        "digital-twin",
        "eclipse-ditto",
        "iot",
        "python"
      ],
      web_commit_signoff_required: false,
      workflows+: {
        default_workflow_permissions: "write",
      },
      environments: [
        orgs.newEnvironment('pypi') {
          deployment_branch_policy: "selected",
          branch_policies+: [
            "tag:v*",
          ],
        },
      ],
    },
  ],
} + {
  # snippet added due to 'https://github.com/EclipseFdn/otterdog-configs/blob/main/blueprints/add-dot-github-repo.yml'
  _repositories+:: [
    orgs.newRepo('.github')
  ],
}