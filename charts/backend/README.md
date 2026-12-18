# Chart for backend

## Default values for values.yaml
- namespace: tasklist
- env:
  - APP_VERSION: 1.0.0
- backend:
  - replicaCount: 2
  - labels:
    - app: tasklist
    - tier: backend
    - release: stable
    - environment: dev
  - image:
    - repository: alreadyusedname/backend@sha256:4fa935154f8964caa29b7b2be1bdebff38e4dc7aa09500b874d42dcf970fc63e
    - name: backend
    - tag: 1.0.0
    - pullPolicy: IfNotPresent
  - service:
    - type: ClusterIP
    - port: 8080
  - secret:
    - name: mongodb-secret
  - resources:
    - requests:
      - cpu: 100m
      - memory: 100Mi
    - limits:
      - cpu: 200m
      - memory: 200Mi
