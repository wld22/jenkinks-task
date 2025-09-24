# Multiplatform Jenkins CI/CD Pipeline

This repository demonstrates a Jenkins Pipeline setup for multi-platform, parameterized builds using Jenkins and Helm inside a Kubernetes cluster.

---

## ⚙️ Technologies Used

- **Jenkins**
- **Helm**
- **Kubernetes (Kind)**
- **Bash / Batch scripts**
- **Declarative Jenkins Pipeline (Groovy)**

---

## 📁 Repository Structure

├── pipeline/
│   └── jenkins.groovy          # Jenkins declarative pipeline
├── build/
│   ├── build-linux.sh          # Build script for Linux
│   ├── build-windows.bat       # Build script for Windows
│   └── build-macos.sh          # Build script for macOS
├── test/
│   ├── run-tests.sh            # Test script for Linux/macOS
│   └── run-tests.bat           # Test script for Windows
├── src/                        # Application source code
└── README.md                   # Project documentation

---

## 🚀 Deploy Jenkins in a Local Kubernetes Cluster

1. Install Kind and create a cluster:
    bash
   kind create cluster --name jenkins

2. Add the Jenkins Helm repository and install Jenkins:

   bash
   helm repo add jenkinsci https://charts.jenkins.io/
   helm repo update
   helm install jenkins jenkinsci/jenkins
   
3. Expose the Jenkins UI:

   bash
   kubectl port-forward svc/jenkins 8080:8080
   
4. Open your browser at: [http://localhost:8080](http://localhost:8080)


## 🛠 Configure Jenkins Pipeline

1. In Jenkins, create a new **Pipeline Job**
2. Set:

   * **Pipeline script from SCM**
   * Git repository: `https://github.com/your-username/your-repo.git`
   * Script path: `pipeline/jenkins.groovy`
3. Save and run the job
4. Choose build parameters (branch, platform, whether to run tests)

---

## 🧪 Build Parameters

* `GIT_BRANCH` — Git branch to build (default: `main`)
* `PLATFORM` — Target platform: `linux`, `windows`, `macos`
* `RUN_TESTS` — Run tests: `true` / `false`

---

## 📸 Example Screenshots

* [Pipeline Configuration](https://github.com/den-vasyliev/kbot/blob/main/pipeline/jenkins-pipeline.png)
* [Parameterized Build Form](https://github.com/den-vasyliev/kbot/blob/main/pipeline/jenkins-job.png)

---

## 📄 License

This project is licensed under the MIT License.




Let me know if you want this as a downloadable file or if you'd like me to fill in your actual GitHub info.
```
