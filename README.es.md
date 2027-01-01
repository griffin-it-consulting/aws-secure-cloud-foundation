<img src="assets/banner.es.png" alt="Griffin IT Consulting™ · SERIE AWS 01 / 07 · Secure Cloud Foundation · Red y auditoría · VPC · CloudTrail · KMS · Emanuel G. Michea" width="100%">

# Red de AWS auditada: VPC, CloudTrail y KMS con Terraform

[English](README.md) · **Español** · [Portafolio AWS](https://griffin-it-consulting.github.io/?lang=es#projects) · [![Pruebas](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

**Problema.** Antes de poner una aplicación en AWS hace falta una red ordenada y un registro de quién hizo qué.<br>
**Qué construí.** Una VPC con subredes separadas, auditoría cifrada, una alarma de tráfico rechazado y un control que frena planes peligrosos.<br>
**Tecnologías.** Terraform, VPC, CloudTrail, KMS, S3, CloudWatch, Python y GitHub Actions.<br>
**Resultado.** Desplegada en AWS con 42 recursos: la auditoría entregó sus archivos y el acceso público quedó bloqueado.<br>
**Límite.** No tuvo servidores ni tráfico, así que la alarma nunca llegó a activarse.

<a id="probada-en-aws"></a>

## Evidencia del despliegue

[![CloudShell muestra 42 recursos creados, la auditoría activa y el acceso público bloqueado (imagen editada)](assets/aws-test-4k/01-cloudshell-controles.png)](assets/aws-test-4k/01-cloudshell-controles.png)

<details>
<summary>Ver las 11 capturas · 4K</summary>

1. [Protección del bucket de auditoría](assets/aws-test-4k/01-cloudshell-controles.png)
2. [Entrega de registros de CloudTrail](assets/aws-test-4k/05-registros-entregados.png)
3. [Retiro de la infraestructura](assets/aws-test-4k/10-eliminado.png)
4. [Red aislada](assets/aws-test-4k/02-red-vpc.png)
5. [Subredes](assets/aws-test-4k/03-subredes.png)
6. [Registro de actividad](assets/aws-test-4k/04-auditoria-cloudtrail.png)
7. [Bucket de auditoría](assets/aws-test-4k/06-bucket-auditoria.png)
8. [Bloqueo de acceso público](assets/aws-test-4k/07-acceso-publico-bloqueado.png)
9. [Clave de cifrado](assets/aws-test-4k/08-clave-cifrado.png)
10. [Alarma de tráfico rechazado](assets/aws-test-4k/09-alarma.png)
11. [Revisión tras la eliminación](assets/aws-test-4k/11-sin-buckets.png)

[Archivo de pruebas](docs/DETALLES.es.md#aws-4k)

</details>

Prueba del 26 de diciembre de 2026, borrada el mismo día. La alarma aparece como `INSUFFICIENT_DATA`: existía, pero no recibió datos. También se ve un cambio pendiente en el cifrado del bucket. Ya está corregido en el código, sin volver a desplegar. [Registro](VALIDATION.md#aws-test--2026-12-26)

<a id="arquitectura"></a>

## Arquitectura

![Dos zonas de disponibilidad con subredes públicas, de aplicación y de datos. CloudTrail archiva eventos en S3. Flow Logs alimenta una alarma independiente en CloudWatch.](assets/architecture-es.svg)

**Auditoría y detección.** CloudTrail registra la actividad de la cuenta en S3. VPC Flow Logs alimenta una alarma independiente en CloudWatch. Separar ambos flujos permite detectar tráfico rechazado sin consultar el archivo de auditoría.

**Alcance de la prueba.** Los eventos llegaron a S3. La alarma quedó en `INSUFFICIENT_DATA`. Falta [comprobar en AWS](docs/PRUEBA-ALARMA.es.md) que 100 flujos rechazados en cinco minutos activen el estado `ALARM` y que la alarma vuelva a `OK` cuando cese el tráfico.

[Ampliar diagrama](assets/architecture-es.svg) · [Detalle técnico](architecture/ARCHITECTURE.es.md) · [Implementación](terraform/modules/networking/main.tf) · [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/)

## Probar el control de planes

Es la parte que puedes ejecutar sin cuenta de AWS. Solo necesita Python 3.10 o posterior.

```bash
git clone https://github.com/griffin-it-consulting/aws-secure-cloud-foundation.git
cd aws-secure-cloud-foundation
python3 -B -m unittest discover -s tests/unit -v
```

Verás que un plan que reemplaza un recurso se detiene, y que una petición de borrado no puede crear nada.

## Por qué está hecho así

- **La red de datos no tiene salida a Internet.** Las bases de datos no la necesitan. Así, un error de configuración en ellas no las deja expuestas directamente.
- **NAT empieza apagado en la prueba.** Cobra por hora aunque nadie lo use. Se activa cuando una aplicación privada necesita salir a Internet.
- **Un script revisa el plan, no solo una persona.** En un plan de cientos de líneas es fácil pasar por alto un `replace`. El control lo busca siempre.

## Estado y próximos pasos

Checkov pasó de 14 hallazgos a 11, cada uno [explicado](docs/SCAN-FINDINGS.md). Un hallazgo nuevo ahora detiene los cambios en GitHub.

La siguiente prueba está lista: crea una máquina temporal, genera conexiones rechazadas y espera a que la alarma cambie a `ALARM`. [Cómo ejecutarla](docs/PRUEBA-ALARMA.es.md). Después siguen la conexión de GitHub con OIDC, NAT y la recuperación del estado.

**No ejecutes los scripts de despliegue para probar.** Crean infraestructura con costo. Lee antes la [guía](docs/DEPLOYMENT.md).

Más: [detalle y 11 capturas](docs/DETALLES.es.md) · [permisos](docs/IAM-POLICIES.md) · [modelo de amenazas](docs/THREAT-MODEL.md)

Código [solo para evaluación](LICENSE)

---

<a name="credenciales"></a>
<p align="center"><strong>Emanuel G. Michea</strong> &nbsp;·&nbsp; Ingeniero de nube</p>

<p align="center">
  <a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543" title="AWS Certified Developer – Associate"><img src="assets/credentials/aws-developer-associate.png" width="46" align="middle" alt="AWS Certified Developer – Associate"></a>
  &nbsp;&nbsp;
  <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce" title="CompTIA Security+ ce"><img src="assets/credentials/comptia-security-plus.png" width="51" align="middle" alt="CompTIA Security+ ce"></a>
  &nbsp;&nbsp;
  <a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6" title="AMD ROCm Certified Associate"><img src="assets/credentials/amd-rocm-associate.png" width="44" align="middle" alt="AMD ROCm Certified Associate"></a>
</p>

<p align="center">
  <a href="https://www.linkedin.com/in/emanuel-g-michea-b6b202449/" title="LinkedIn"><img src="assets/credentials/linkedin.svg" width="20" align="absmiddle" alt="">&nbsp;LinkedIn</a>
  &nbsp;&nbsp;&nbsp;
  <a href="mailto:emanuelgm1998@gmail.com" title="Correo"><img src="assets/credentials/email.svg" width="20" align="absmiddle" alt="">&nbsp;Correo</a>
</p>
