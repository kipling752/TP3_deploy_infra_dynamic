# TP-3 — Deploy an EC2 with dynamic configuration

Ce dossier contient une configuration Terraform minimale pour déployer une instance EC2 avec :
- Une Elastic IP publique attachée
- Un Security Group ouvrant les ports 80 et 443
- Une variable `instance_type` (défaut : `t2.nano`, exemple d'override : `t2.micro`)
- Key pair par défaut `devops-<prenom>` (variable `prenom`, valeur par défaut `principe`)
- Tag Name = `ec2-<prenom>`

Fichiers :
- `ec2.tf` : ressources et provider
- `variables.tf` : variables et valeurs par défaut
- `terraform.tfvars.example` : exemple de paramètres à copier dans `terraform.tfvars`

How to use

1. Copier l'exemple de variables :

```pwsh
cp terraform.tfvars.example terraform.tfvars
# Editer terraform.tfvars si nécessaire
```

2. Initialiser et afficher le plan :

```pwsh
Set-Location -Path "D:\Eazytraining\terraform\deploy_infra_dynamic"
terraform init
terraform plan
```

3. Pour appliquer (attention aux coûts) :

```pwsh
terraform apply
```

4. Pour détruire les ressources :

```pwsh
terraform destroy
```

Notes
- Le provider AWS utilise par défaut `../.secrets/credentials` et le profile `default`. Assurez-vous que ce fichier existe et contient des identifiants valides.
- Le `terraform plan` peut échouer si les credentials AWS sont absents ou invalides.
