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
