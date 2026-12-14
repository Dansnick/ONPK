# Chart for frontend

## Default values for values.yaml
- namespace: tasklist
- appVersion: 1.0.0
- env:
  - BACKEND_URL: http://localhost:8080
  - APP_VERSION: 1.0.0-dev
- frontend:
  - replicaCount: 3
  - labels:
    - app: tasklist
    - tier: frontend
    - release: stable
    - environment: dev
  - image:
    - repository: alreadyusedname/frontend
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
