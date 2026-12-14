# Chart for database

## Default values in values.yaml
- namespace: tasklist
- appVersion: 7.0.0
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
    - tag: 7
    - pullPolicy: IfNotPresent
  - service:
    - type: ClusterIP
    - port: 27017
  - resources:
    - requests:
      - cpu: 100m
      - memory: 100Mi
    - limits:
      - cpu: 200m
      - memory: 200Mi
  - volume:
    - name: tasklist-volume
    - path: /cache
