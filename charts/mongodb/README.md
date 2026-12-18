# Chart for database

## Default values in values.yaml
- namespace: tasklist
- env:
  - APP_VERSION: 7.0.0
- mongodb:
  - replicaCount: 1
  - labels:
    - app: tasklist
    - tier: database
    - release: stable
    - environment: dev
  - image:
    - repository: mongo
    - name: mongo
    - pullPolicy: IfNotPresent
  - service:
    - type: ClusterIP
    - port: 27017
  - resources:
    - requests:
      - cpu: 100m
      - memory: 100Mi
    - limits:
      - cpu: 1000m
      - memory: 1Gi
  - volume:
    - name: tasklist-volume
    - path: /cache
