{{/* Labels */}}
{{- define "mongodb.labels" -}}
app: {{ .Values.mongodb.labels.app | quote }}
tier: {{ .Values.mongodb.labels.tier | quote }}
release: {{ .Values.mongodb.labels.release | quote }}
environment: {{ .Values.mongodb.labels.environment | quote }}
{{- end }}

{{/* Selector Labels */}}
{{- define "mongodb.selectorLabels" -}}
app: {{ .Values.mongodb.labels.app | quote }}
tier: {{ .Values.mongodb.labels.tier | quote }}
{{- end }}

{{/* Resources */}}
{{- define "mongodb.resources" -}}
requests:
  cpu: {{ .Values.mongodb.resources.requests.cpu | quote }}
  memory: {{ .Values.mongodb.resources.requests.memory | quote }}
limits:
  cpu: {{ .Values.mongodb.resources.limits.cpu | quote }}
  memory: {{ .Values.mongodb.resources.limits.memory | quote }}
{{- end }}

{{/* Generate a random username */}}
{{- define "mongodb.generateUsername" -}}
{{- $existingSecret := lookup "v1" "Secret" ".Release.namespace" "mongo-secret" -}}
  {{- if $existingSecret -}}
    {{- index $existingSecret.data "username" | b64dec -}}
  {{- else }}
    {{- randAlphaNum 16 -}}
  {{- end }}
{{- end }}

{{/* Generate a random password */}}
{{- define "mongodb.generatePassword" -}}
{{- $existingSecret := lookup "v1" "Secret" ".Release.namespace" "mongo-secret" -}}
  {{- if $existingSecret -}}
    {{- index $existingSecret.data "password" | b64dec -}}
  {{- else }}
    {{- randAlphaNum 16 -}}
  {{- end }}
{{- end }}
