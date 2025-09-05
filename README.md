# Static Web App with Docker & Kubernetes

A simple static website containerized with Docker, deployed using Kubernetes (Minikube).

---

## Project Structure
static-web-k8s/
│── index.html
│── Dockerfile
│── deployment.yaml
│── service.yaml

---

## 🚀 Run Locally with Docker
docker build -t my-static-web .
docker run -d -p 8080:80 my-static-web
# Open in browser
http://localhost:8080

---

## 🐳 Push to Docker Hub
# Tag (replace <username> with your Docker Hub username)
docker tag my-static-web <username>/my-static-web:v1
docker login
docker push <username>/my-static-web:v1

---

## ☸️ Deploy on Kubernetes (Minikuube

### Deploy Steps
minikube start
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl get pods
kubectl get svc
minikube service static-web-service

---

## 🧹 Cleanup
kubectl delete -f deployment.yaml
kubectl delete -f service.yaml
minikube stop

---

## ⚡ Notes
- Replace <username> with your Docker Hub username.  
- NodePort is auto-assigned if not specified.  
- minikube service <service-name> opens the app in browser automatically.  
- Works locally without cloud providers.
