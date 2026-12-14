{{/*
Expand the name of the chart.
*/}}
{{- define "mongodb.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "mongodb.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "mongodb.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "mongodb.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "mongodb.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}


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
