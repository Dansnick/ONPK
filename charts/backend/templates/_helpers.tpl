{{/*
Expand the name of the chart.
*/}}
{{- define "backend.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "backend.fullname" -}}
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
{{- define "backend.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "backend.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "backend.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}


{{/* Labels */}}
{{- define "backend.labels" -}}
app: {{ .Values.backend.labels.app | quote }}
tier: {{ .Values.backend.labels.tier | quote }}
release: {{ .Values.backend.labels.release | quote }}
environment: {{ .Values.backend.labels.environment | quote }}
{{- end }}

{{/* Selector Labels */}}
{{- define "backend.selectorLabels" -}}
app: {{ .Values.backend.labels.app | quote }}
tier: {{ .Values.backend.labels.tier | quote }}
{{- end }}

{{/* Resources */}}
{{- define "backend.resources" -}}
requests:
  cpu: {{ .Values.backend.resources.requests.cpu | quote }}
  memory: {{ .Values.backend.resources.requests.memory | quote }}
limits:
  cpu: {{ .Values.backend.resources.limits.cpu | quote }}
  memory: {{ .Values.backend.resources.limits.memory | quote }}
{{- end }}
