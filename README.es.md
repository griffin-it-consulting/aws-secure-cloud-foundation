<img src="assets/banner.es.png" alt="Griffin IT Consulting™ · SERIE AWS 01 / 07 · Secure Cloud Foundation · Red y auditoría · VPC · CloudTrail · KMS · Emanuel G. Michea" width="100%">

# Red de AWS auditada: VPC, CloudTrail y KMS con Terraform

[English](README.md) · [![Pruebas](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

**Problema.** Antes de poner una aplicación en AWS hace falta una red ordenada y un registro de quién hizo qué.<br>
**Qué construí.** Una VPC con subredes separadas, auditoría cifrada, una alarma de tráfico rechazado y un control que frena planes peligrosos.<br>
**Tecnologías.** Terraform, VPC, CloudTrail, KMS, S3, CloudWatch, Python y GitHub Actions.<br>
**Resultado.** Desplegada en AWS con 42 recursos: la auditoría entregó sus archivos y el acceso público quedó bloqueado.<br>
**Límite.** No tuvo servidores ni tráfico, así que la alarma nunca llegó a activarse.

<a id="probada-en-aws"></a>

## Evidencia del despliegue

[![CloudShell muestra 42 recursos creados, la auditoría activa y el acceso público bloqueado](assets/evidence-1920/01-cloudshell-controles.png)](assets/evidence-full-hd/01-cloudshell-controles.png)

*Vista editada de CloudShell* · [Full HD · 1920 × 1080](assets/evidence-full-hd/01-cloudshell-controles.png) · [Sin márgenes](assets/evidence-1920/01-cloudshell-controles.png) · [Original](assets/aws-test/01-despliegue-y-controles.png) · [4K](assets/aws-test-4k/01-cloudshell-controles.png)

<details>
<summary>Ver las 11 capturas y sus resoluciones</summary>

La primera vista es una edición de la captura de CloudShell. Consulta la columna **Original** para verificar los datos de cada prueba. La versión Full HD añade márgenes para evitar recortes.

| Captura | Full HD | Sin márgenes | Original | 4K |
| --- | --- | --- | --- | --- |
| 01 · Protección del bucket de auditoría | [Full HD](assets/evidence-full-hd/01-cloudshell-controles.png) | [1920 × 1024](assets/evidence-1920/01-cloudshell-controles.png) | [Original](assets/aws-test/01-despliegue-y-controles.png) | [4K](assets/aws-test-4k/01-cloudshell-controles.png) |
| 02 · Entrega de registros de CloudTrail | [Full HD](assets/evidence-full-hd/05-registros-entregados.png) | [1920 × 767](assets/evidence-1920/05-registros-entregados.png) | [Original](assets/aws-test/05-registros-entregados.png) | [4K](assets/aws-test-4k/05-registros-entregados.png) |
| 03 · Retiro de la infraestructura | [Full HD](assets/evidence-full-hd/10-eliminado.png) | [1920 × 767](assets/evidence-1920/10-eliminado.png) | [Original](assets/aws-test/10-eliminado.png) | [4K](assets/aws-test-4k/10-eliminado.png) |
| 04 · Red aislada | [Full HD](assets/evidence-full-hd/02-red-vpc.png) | [1920 × 1111](assets/evidence-1920/02-red-vpc.png) | [Original](assets/aws-test/02-red-vpc.png) | [4K](assets/aws-test-4k/02-red-vpc.png) |
| 05 · Subredes | [Full HD](assets/evidence-full-hd/03-subredes.png) | [1920 × 767](assets/evidence-1920/03-subredes.png) | [Original](assets/aws-test/03-subredes.png) | [4K](assets/aws-test-4k/03-subredes.png) |
| 06 · Registro de actividad | [Full HD](assets/evidence-full-hd/04-auditoria-cloudtrail.png) | [1920 × 1111](assets/evidence-1920/04-auditoria-cloudtrail.png) | [Original](assets/aws-test/04-auditoria-cloudtrail.png) | [4K](assets/aws-test-4k/04-auditoria-cloudtrail.png) |
| 07 · Bucket de auditoría | [Full HD](assets/evidence-full-hd/06-bucket-auditoria.png) | [1920 × 1111](assets/evidence-1920/06-bucket-auditoria.png) | [Original](assets/aws-test/06-bucket-auditoria.png) | [4K](assets/aws-test-4k/06-bucket-auditoria.png) |
| 08 · Bloqueo de acceso público | [Full HD](assets/evidence-full-hd/07-acceso-publico-bloqueado.png) | [1920 × 1111](assets/evidence-1920/07-acceso-publico-bloqueado.png) | [Original](assets/aws-test/07-acceso-publico-bloqueado.png) | [4K](assets/aws-test-4k/07-acceso-publico-bloqueado.png) |
| 09 · Clave de cifrado | [Full HD](assets/evidence-full-hd/08-clave-cifrado.png) | [1920 × 1111](assets/evidence-1920/08-clave-cifrado.png) | [Original](assets/aws-test/08-clave-cifrado.png) | [4K](assets/aws-test-4k/08-clave-cifrado.png) |
| 10 · Alarma de tráfico rechazado | [Full HD](assets/evidence-full-hd/09-alarma.png) | [1920 × 1111](assets/evidence-1920/09-alarma.png) | [Original](assets/aws-test/09-alarma.png) | [4K](assets/aws-test-4k/09-alarma.png) |
| 11 · Revisión tras la eliminación | [Full HD](assets/evidence-full-hd/11-sin-buckets.png) | [1920 × 1111](assets/evidence-1920/11-sin-buckets.png) | [Original](assets/aws-test/11-sin-buckets.png) | [4K](assets/aws-test-4k/11-sin-buckets.png) |

[Archivo de pruebas](docs/DETALLES.es.md#aws-4k)

</details>

Prueba del 26 de diciembre de 2026, borrada el mismo día. La alarma aparece como `INSUFFICIENT_DATA`: existía, pero no recibió datos. También se ve un cambio pendiente en el cifrado del bucket. Ya está corregido en el código, sin volver a desplegar. [Registro](VALIDATION.md#aws-test--2026-12-26)

<a id="arquitectura"></a>

## Arquitectura

![Dos zonas de disponibilidad con subredes públicas, de aplicación y de datos. CloudTrail archiva eventos en S3. Flow Logs alimenta una alarma independiente en CloudWatch.](assets/architecture-es.svg)

Las dos subredes públicas usan la misma puerta de enlace de Internet. El bucket de auditoría recibió eventos. La alarma de tráfico quedó sin datos para evaluar.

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
<p>
  <strong>Emanuel G. Michea</strong> &nbsp;·&nbsp; <sub>Cloud Engineer</sub><br>
  <sub>
    <a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/credentials/aws-developer-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AWS Certified Developer – Associate</a><br>
    <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/credentials/comptia-security-plus.png" height="30" width="30" align="middle" alt="">&nbsp;CompTIA Security+ ce</a><br>
    <a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6"><img src="assets/credentials/amd-rocm-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AMD ROCm Certified Associate</a>
  </sub>
</p>
<p>
  <sub><a href="https://www.linkedin.com/in/emanuel-g-michea-b6b202449/"><img src="assets/credentials/linkedin.svg" height="22" width="22" align="middle" alt="">&nbsp;LinkedIn</a>&nbsp;&nbsp;&nbsp;<a href="mailto:emanuelgm1998@gmail.com"><img src="assets/credentials/email.svg" height="19" width="19" align="middle" alt="">&nbsp;Correo</a></sub>
</p>
