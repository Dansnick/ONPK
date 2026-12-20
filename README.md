# ONPK - Orchestračné nástroje pre kontajnery

**ONPK** je projekt zameraný na kontajnerizáciu, nasadenie pomocou Helm a CI/CD pipeline s využitím FluxCD pre kontinuálne nasadenie (CD).

## Obsah
- [Kontajnerizácia](#kontajnerizácia)
- [Helm](#helm)
- [CI/CD s FluxCD](#cicd-s-fluxcd)

---

## Kontajnerizácia

Projekt je kontajnerizovaný pomocou Dockeru. Nasadenie kontajnerov je možné priamo cez `docker run`.

### Nasadenie
1. **Stiahnutie obrazu**:
   ```bash
   docker pull alreadyusedname/backend:1.1.8
   docker pull alreadyusedname/frontend:1.1.8
   ```
2. **Spustenie kontajnera**:
   ```bash
   docker run -d -p 8080:8080 alreadyusedname/backend:1.1.8
   docker run -d -p 3000:3000 alreadyusedname/frontend:1.1.8
   ```

### Overenie funkčnosti
1. **Zoznam bežiacich kontajnerov**:
   ```bash
   docker ps
   ```
   - Kontajnery `frontend` a `backend` by mali byť v stave `Up`.

2. **Overenie prístupnosti služby**:
   Po uvedení http://localhost:8080/api/info do prehliadača je očakávaná odpoveď pre backend: verzia z APP_VERSION a hodnota databaseConnected: false.
   Po uvedení http://localhost:3000 do prehliadača je očakávané vykreslenie stránky Tasklist.

---

## Helm

Projekt podporuje nasadenie pomocou Helm chartov pre Kubernetes.

### Nasadenie
1. **Pridať Helm repozitár** (ak je potrebné):
   ```bash
   helm repo add onpk https://dansnick.github.io/ONPK/charts/
   helm repo update
   ```
2. **Nasadenie chartu**:
   ```bash
   helm install mongodb ./charts/mongodb --namespace tasklist --create-namespace
   helm install backend ./charts/backend --namespace tasklist --create-namespace
   helm install frontend ./charts/frontend --namespace tasklist --create-namespace
   ```
3. **Spustenie port-forward**
   ```bash
   kubectl port-forward deployment/frontend 3000:3000 --namespace tasklist
   ```

### Overenie funkčnosti
1. **Zoznam nasadených podov**:
   ```bash
   kubectl get pods --namespace tasklist
   ```
   - Všetky pody by mali byť v stave `Running`.

2. **Overenie prístupnosti služby**:
   ```bash
   kubectl get svc --namespace tasklist
   ```
   - Získanie externého alebo interného endpointu služby.

3. **Overenie logov**:
   ```bash
   kubectl logs -l app=tasklist --namespace tasklist
   ```
   - Overenie, že služba beží bez chýb.
   - Po nasadení všetkých chartov musí stavový riadok hlásiť pripojenie a musí byť možné úlohu pridať, zmazať a označiť ju ako splnenú. Po zvýšení počtu replík backendu sa bude meniť v pätičke identifikácia inštancie.

---

## CI/CD s FluxCD

CI je riešený prostredníctvom GitHub Actions v priečinku .github/workflows. Riešenie prostredníctvom GitHub Actions bolo oproti Tektonu zvolené z dôvodov väčšej jednoduchosti. Pri GitHub Actions je možné riešiť napr. CI pipeline jedným workflow súborom. Na druhej strane pri Tektone by bolo vyžadovaných viacero súborov ako napr. pipeline, pipelineRun, task, taskRun, apod.
FluxCD je využívaný pre kontinuálne nasadenie (CD) z GitHub repozitára.

### Nastavenie FluxCD
1. **Inštalácia FluxCD CLI** (ak nie je nainštalovaný):
   ```bash
   curl -s https://fluxcd.io/install.sh | sudo bash
   flux check
   ```
2. **Pripojenie k repozitáru**:
   ```bash
   flux bootstrap github \
     --owner=Dansnick \
     --repository=ONPK \
     --branch=main \
     --path=./gitops/
   ```

### Overenie funkčnosti
1. **Overenie synchronizácie FluxCD**:
   ```bash
   flux get kustomizations
   ```
   - Všetky `kustomizations` by mali mať stav `Ready`.

2. **Overenie nasadených zdrojov**:
   ```bash
   flux get sources git
   ```
   - Overenie, že FluxCD sledované repozitáre sú synchronizované.

3. **Overenie nasadených aplikácií**:
   ```bash
   kubectl get pods --namespace tasklist
   ```
   - Všetky pody by mali byť v stave `Running`.

4. **Overenie CI pipeline (GitHub Actions)**:
   - Navštíviť [Actions](https://github.com/Dansnick/ONPK/actions) v GitHub repozitári.
   - Overiť, že posledné spustenie pipeline bolo úspešné.

---
