
{{- define "helm-app.name" -}}
helm-app
{{- end }}

{{- define "helm-app.fullname" -}}
{{ .Release.Name }}-{{ include "helm-app.name" . }}
{{- end }}

