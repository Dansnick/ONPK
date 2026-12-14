{{/*
Expand the name of the chart.
*/}}
{{- define "frontend.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "frontend.fullname" -}}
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
{{- define "frontend.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "frontend.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "frontend.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}


{{/* Labels */}}
{{- define "frontend.labels" -}}
app: {{ .Values.frontend.labels.app | quote }}
tier: {{ .Values.frontend.labels.tier | quote }}
release: {{ .Values.frontend.labels.release | quote }}
environment: {{ .Values.frontend.labels.environment | quote }}
{{- end }}

{{/* Selector Labels */}}
{{- define "frontend.selectorLabels" -}}
app: {{ .Values.frontend.labels.app | quote }}
tier: {{ .Values.frontend.labels.tier | quote }}
{{- end }}

{{/* Resources */}}
{{- define "frontend.resources" -}}
requests:
  cpu: {{ .Values.frontend.resources.requests.cpu | quote }}
  memory: {{ .Values.frontend.resources.requests.memory | quote }}
limits:
  cpu: {{ .Values.frontend.resources.limits.cpu | quote }}
  memory: {{ .Values.frontend.resources.limits.memory | quote }}
{{- end }}
