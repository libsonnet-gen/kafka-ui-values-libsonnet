{
  autoscaling: {
    // Default: `false`
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    // Default: `100`
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    // Default: `1`
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
  },
  envs: {
    // Set of the environment variables to pass to Kafbat-UI
    withConfig(config): { envs+: { config: config } },
    // The mapping of configmap and keyName to get env variable.
    withConfigMappings(configMappings): { envs+: { configMappings: configMappings } },
    // The mapping of configmap and keyName to get env variable.
    //
    // **Note:** This function merges passed data with existing values
    withConfigMappingsMixin(configMappings): { envs+: { configMappings+: configMappings } },
    // Set of the environment variables to pass to Kafbat-UI
    //
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { envs+: { config+: config } },
    // Set of the sensitive environment variables to pass to Kafbat-UI
    withSecret(secret): { envs+: { secret: secret } },
    // The mapping of existing secret to env variable.
    withSecretMappings(secretMappings): { envs+: { secretMappings: secretMappings } },
    // The mapping of existing secret to env variable.
    //
    // **Note:** This function merges passed data with existing values
    withSecretMappingsMixin(secretMappings): { envs+: { secretMappings+: secretMappings } },
    // Set of the sensitive environment variables to pass to Kafbat-UI
    //
    // **Note:** This function merges passed data with existing values
    withSecretMixin(secret): { envs+: { secret+: secret } },
  },
  image: {
    // [string] image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // [string] image registry
    //
    // Default: `"ghcr.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // [string] image repository
    //
    // Default: `"kafbat/kafka-ui"`
    withRepository(repository): { image+: { repository: repository } },
    // [string] image tag (immutable tags are recommended)
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    // Transforms each element using the function f.
    mapPrecedingPaths(f): { ingress+: { precedingPaths: std.map(f, super.precedingPaths) } },
    // Transforms each element using the function f.
    mapSucceedingPaths(f): { ingress+: { succeedingPaths: std.map(f, super.succeedingPaths) } },
    tls: {
      // Enable TLS configuration for the host defined at `ingress.host` parameter
      //
      // Default: `false`
      withEnabled(enabled): { ingress+: { tls+: { enabled: enabled } } },
      // [string] The name of a pre-created Secret containing a TLS private key and certificate
      //
      // Default: `""`
      withSecretName(secretName): { ingress+: { tls+: { secretName: secretName } } },
    },
    // [object] Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // [object] Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // [string] Enable ingress record generation for Kafka-UI
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    // Default hostname for the ingress record
    //
    // Default: `""`
    withHost(host): { ingress+: { host: host } },
    // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
    //
    // Default: `""`
    withIngressClassName(ingressClassName): { ingress+: { ingressClassName: ingressClassName } },
    // [object] Labels for the Ingress
    withLabels(labels): { ingress+: { labels: labels } },
    // [object] Labels for the Ingress
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { ingress+: { labels+: labels } },
    // Default path for the ingress record
    //
    // Default: `"/"`
    withPath(path): { ingress+: { path: path } },
    // Ingress path type
    //
    // Default: `"Prefix"`
    withPathType(pathType): { ingress+: { pathType: pathType } },
    // [array] HTTP paths to add to the Ingress before the default path
    withPrecedingPaths(precedingPaths): { ingress+: { precedingPaths: if std.isArray(v=precedingPaths) then precedingPaths else [precedingPaths] } },
    // [array] HTTP paths to add to the Ingress before the default path
    //
    // **Note:** This function appends passed data to existing values
    withPrecedingPathsMixin(precedingPaths): { ingress+: { precedingPaths+: if std.isArray(v=precedingPaths) then precedingPaths else [precedingPaths] } },
    // [array] Http paths to add to the Ingress after the default path
    withSucceedingPaths(succeedingPaths): { ingress+: { succeedingPaths: if std.isArray(v=succeedingPaths) then succeedingPaths else [succeedingPaths] } },
    // [array] Http paths to add to the Ingress after the default path
    //
    // **Note:** This function appends passed data to existing values
    withSucceedingPathsMixin(succeedingPaths): { ingress+: { succeedingPaths+: if std.isArray(v=succeedingPaths) then succeedingPaths else [succeedingPaths] } },
    withTls(tls): { ingress+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { ingress+: { tls+: tls } },
  },
  // Transforms each element using the function f.
  mapEnv(f): { env: std.map(f, super.env) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapVolumeMounts(f): { volumeMounts: std.map(f, super.volumeMounts) },
  // Transforms each element using the function f.
  mapVolumes(f): { volumes: std.map(f, super.volumes) },
  networkPolicy: {
    egressRules: {
      // Transforms each element using the function f.
      mapCustomRules(f): { networkPolicy+: { egressRules+: { customRules: std.map(f, super.customRules) } } },
      withCustomRules(customRules): { networkPolicy+: { egressRules+: { customRules: if std.isArray(v=customRules) then customRules else [customRules] } } },
      // **Note:** This function appends passed data to existing values
      withCustomRulesMixin(customRules): { networkPolicy+: { egressRules+: { customRules+: if std.isArray(v=customRules) then customRules else [customRules] } } },
    },
    ingressRules: {
      // Transforms each element using the function f.
      mapCustomRules(f): { networkPolicy+: { ingressRules+: { customRules: std.map(f, super.customRules) } } },
      withCustomRules(customRules): { networkPolicy+: { ingressRules+: { customRules: if std.isArray(v=customRules) then customRules else [customRules] } } },
      // **Note:** This function appends passed data to existing values
      withCustomRulesMixin(customRules): { networkPolicy+: { ingressRules+: { customRules+: if std.isArray(v=customRules) then customRules else [customRules] } } },
    },
    withEgressRules(egressRules): { networkPolicy+: { egressRules: egressRules } },
    // **Note:** This function merges passed data with existing values
    withEgressRulesMixin(egressRules): { networkPolicy+: { egressRules+: egressRules } },
    // Specifies whether a NetworkPolicy should be created
    //
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    withIngressRules(ingressRules): { networkPolicy+: { ingressRules: ingressRules } },
    // **Note:** This function merges passed data with existing values
    withIngressRulesMixin(ingressRules): { networkPolicy+: { ingressRules+: ingressRules } },
  },
  // [object] The security settings that you specify for a Pod apply to all Containers in the Pod
  podSecurityContext: {
    // Default: `2000`
    withFsGroup(fsGroup): { podSecurityContext+: { fsGroup: fsGroup } },
  },
  probes: {
    liveness: {
      // Initial delay seconds for liveness probe
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { probes+: { liveness+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for liveness probe
      //
      // Default: `30`
      withPeriodSeconds(periodSeconds): { probes+: { liveness+: { periodSeconds: periodSeconds } } },
      // Timeout seconds for liveness probe
      //
      // Default: `10`
      withTimeoutSeconds(timeoutSeconds): { probes+: { liveness+: { timeoutSeconds: timeoutSeconds } } },
    },
    readiness: {
      // Initial delay seconds for readiness probe
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { probes+: { readiness+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readiness probe
      //
      // Default: `30`
      withPeriodSeconds(periodSeconds): { probes+: { readiness+: { periodSeconds: periodSeconds } } },
      // Timeout seconds for readiness probe
      //
      // Default: `10`
      withTimeoutSeconds(timeoutSeconds): { probes+: { readiness+: { timeoutSeconds: timeoutSeconds } } },
    },
    startup: {
      // Failure threshold for startup probe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { probes+: { startup+: { failureThreshold: failureThreshold } } },
      // Period seconds for startup probe
      //
      // Default: `40`
      withPeriodSeconds(periodSeconds): { probes+: { startup+: { periodSeconds: periodSeconds } } },
      // Timeout seconds for startup probe
      //
      // Default: `10`
      withTimeoutSeconds(timeoutSeconds): { probes+: { startup+: { timeoutSeconds: timeoutSeconds } } },
    },
    withLiveness(liveness): { probes+: { liveness: liveness } },
    // **Note:** This function merges passed data with existing values
    withLivenessMixin(liveness): { probes+: { liveness+: liveness } },
    withReadiness(readiness): { probes+: { readiness: readiness } },
    // **Note:** This function merges passed data with existing values
    withReadinessMixin(readiness): { probes+: { readiness+: readiness } },
    withStartup(startup): { probes+: { startup: startup } },
    // **Note:** This function merges passed data with existing values
    withStartupMixin(startup): { probes+: { startup+: startup } },
    // Set field schema as HTTPS for readines and liveness probe
    //
    // Default: `false`
    withUseHttpsScheme(useHttpsScheme): { probes+: { useHttpsScheme: useHttpsScheme } },
  },
  // [object] The security settings that you specify for a Kafka-UI container
  securityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { securityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
    // Default: `false`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Default: `2000`
    withRunAsGroup(runAsGroup): { securityContext+: { runAsGroup: runAsGroup } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `1000`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
    withSeccompProfile(seccompProfile): { securityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { securityContext+: { seccompProfile+: seccompProfile } },
  },
  service: {
    // [object] Labels for the Service
    withLabels(labels): { service+: { labels: labels } },
    // [object] Labels for the Service
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    // Kafka-UI pod port number
    //
    // Default: `80`
    withPort(port): { service+: { port: port } },
    // Kafka-UI service type
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Additional Service Account annotations
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Additional Service Account annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Specifies whether a ServiceAccount should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the ServiceAccount to use.
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  // Affinity for Kafka-UI pods assignment
  withAffinity(affinity): { affinity: affinity },
  // Affinity for Kafka-UI pods assignment
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // [object] Annotations to be added to kafka-ui Deployment
  withAnnotations(annotations): { annotations: annotations },
  // [object] Annotations to be added to kafka-ui Deployment
  //
  // **Note:** This function merges passed data with existing values
  withAnnotationsMixin(annotations): { annotations+: annotations },
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  // [object] Envs to be added to the Kafka-UI container
  withEnv(env): { env: if std.isArray(v=env) then env else [env] },
  // [object] Envs to be added to the Kafka-UI container
  //
  // **Note:** This function appends passed data to existing values
  withEnvMixin(env): { env+: if std.isArray(v=env) then env else [env] },
  withEnvs(envs): { envs: envs },
  // **Note:** This function merges passed data with existing values
  withEnvsMixin(envs): { envs+: envs },
  // [string] Name of the existing ConfigMap with kafbat-ui environment variables
  //
  // Default: `""`
  withExistingConfigMap(existingConfigMap): { existingConfigMap: existingConfigMap },
  // Name of the existing Secret with Kafbat-UI environment variables
  //
  // Default: `""`
  withExistingSecret(existingSecret): { existingSecret: existingSecret },
  // Specify additional containers in extraContainers.
  //
  // Default: `""`
  withExtraContainers(extraContainers): { extraContainers: extraContainers },
  // String to fully override app name
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // [object] Kafka-UI pods host aliases
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // [object] Kafka-UI pods host aliases
  //
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Docker registry secret names as an array
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Docker registry secret names as an array
  //
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // Add additional init containers to the Kafka-UI pods
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Add additional init containers to the Kafka-UI pods
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // [object] Labels to be added to kafka-ui Deployment
  withLabels(labels): { labels: labels },
  // [object] Labels to be added to kafka-ui Deployment
  //
  // **Note:** This function merges passed data with existing values
  withLabelsMixin(labels): { labels+: labels },
  // String to partially override chart name
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  // Node labels for Kafka-UI pods assignment
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for Kafka-UI pods assignment
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // Annotations for Kafka-UI pods
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotations for Kafka-UI pods
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Extra labels for Kafka-UI pods
  withPodLabels(podLabels): { podLabels: podLabels },
  // Extra labels for Kafka-UI pods
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  // [object] The security settings that you specify for a Pod apply to all Containers in the Pod
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // [object] The security settings that you specify for a Pod apply to all Containers in the Pod
  //
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  withProbes(probes): { probes: probes },
  // **Note:** This function merges passed data with existing values
  withProbesMixin(probes): { probes+: probes },
  // Number of Kafka-UI replicas to deploy
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // [object] Set Kafka-UI pod requests and limits for different resources like CPU or memory (essential for production workloads)
  withResources(resources): { resources: resources },
  // [object] Set Kafka-UI pod requests and limits for different resources like CPU or memory (essential for production workloads)
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // [nullable] Specify how many old ReplicaSets for this Deployment you want to retain
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // [object] The security settings that you specify for a Kafka-UI container
  withSecurityContext(securityContext): { securityContext: securityContext },
  // [object] The security settings that you specify for a Kafka-UI container
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // Tolerations for Kafka-UI pods assignment
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for Kafka-UI pods assignment
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // [object] Optionally specify additional volumeMounts for the kafka-UI container
  withVolumeMounts(volumeMounts): { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
  // [object] Optionally specify additional volumeMounts for the kafka-UI container
  //
  // **Note:** This function appends passed data to existing values
  withVolumeMountsMixin(volumeMounts): { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
  // [object] Optionally specify additional volumes for the Kafka-UI pods
  withVolumes(volumes): { volumes: if std.isArray(v=volumes) then volumes else [volumes] },
  // [object] Optionally specify additional volumes for the Kafka-UI pods
  //
  // **Note:** This function appends passed data to existing values
  withVolumesMixin(volumes): { volumes+: if std.isArray(v=volumes) then volumes else [volumes] },
  // Kafbat-UI config in Yaml format
  withYamlApplicationConfig(yamlApplicationConfig): { yamlApplicationConfig: yamlApplicationConfig },
  // Map with name and keyName keys, name refers to the existing ConfigMap, keyName refers to the ConfigMap key with Kafbat-UI config in Yaml format
  withYamlApplicationConfigConfigMap(yamlApplicationConfigConfigMap): { yamlApplicationConfigConfigMap: yamlApplicationConfigConfigMap },
  // Map with name and keyName keys, name refers to the existing ConfigMap, keyName refers to the ConfigMap key with Kafbat-UI config in Yaml format
  //
  // **Note:** This function merges passed data with existing values
  withYamlApplicationConfigConfigMapMixin(yamlApplicationConfigConfigMap): { yamlApplicationConfigConfigMap+: yamlApplicationConfigConfigMap },
  // Kafbat-UI config in Yaml format
  //
  // **Note:** This function merges passed data with existing values
  withYamlApplicationConfigMixin(yamlApplicationConfig): { yamlApplicationConfig+: yamlApplicationConfig },
  // Secret with name and keyName keys, name refers to the existing ConfigMap, keyName refers to the ConfigMap key with Kafbat-UI config in Yaml format
  withYamlApplicationConfigSecret(yamlApplicationConfigSecret): { yamlApplicationConfigSecret: yamlApplicationConfigSecret },
  // Secret with name and keyName keys, name refers to the existing ConfigMap, keyName refers to the ConfigMap key with Kafbat-UI config in Yaml format
  //
  // **Note:** This function merges passed data with existing values
  withYamlApplicationConfigSecretMixin(yamlApplicationConfigSecret): { yamlApplicationConfigSecret+: yamlApplicationConfigSecret },
}
