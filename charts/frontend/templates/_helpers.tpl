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
