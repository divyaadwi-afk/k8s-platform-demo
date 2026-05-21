{{- define "k8s-platform-demo.name" -}}
{{- default .Chart.Name .Values.nameOverride -}}
{{- end -}}

{{- define "k8s-platform-demo.fullname" -}}
{{- printf "%s-%s" (include "k8s-platform-demo.name" .) .Release.Name -}}
{{- end -}}
