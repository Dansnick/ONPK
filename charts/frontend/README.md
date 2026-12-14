# Chart for frontend

## Default values for values.yaml
- namespace: tasklist
- appVersion: 1.0.0
- env:
  - BACKEND_URL: http://backend:8080
  - APP_VERSION: 1.0.0-dev
- frontend:
  - replicaCount: 3
  - labels:
    - app: tasklist
    - tier: frontend
    - release: stable
    - environment: dev
  - image:
    - repository: alreadyusedname/frontend@sha256:4a5ffc20e9af183699ef05321a86a9e333cd15cd6c28385a75bb87ba22a08e39
    - name: frontend
    - pullPolicy: IfNotPresent
  - service:
    - type: ClusterIP
    - port: 80
  - resources:
    - requests:
      - cpu: 100m
      - memory: 100Mi
    - limits:
      - cpu: 200m
      - memory: 200Mi