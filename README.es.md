<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.es.png" alt="AWS Secure Cloud Foundation" width="100%"></a>

# AWS Secure Cloud Foundation

**Decide cómo gestionar el tráfico, los accesos y la auditoría antes de incorporar una aplicación.**

[![Estado de las pruebas](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

Serie de arquitectura AWS 01/07 &nbsp;·&nbsp; [English](README.md)

[Arquitectura](#arquitectura) &nbsp;·&nbsp; [Revisión local](#inicio-rápido) &nbsp;·&nbsp; [Evidencia](#seguridad-y-validación) &nbsp;·&nbsp; [Alcance del piloto](COMMERCIAL-BRIEF.es.md)

</div>

Esta referencia Terraform cubre una cuenta y región AWS por estado. El equipo de plataforma puede comparar aislamiento de red, cobertura de registros y costos recurrentes antes de elegir un perfil.

> **Candidato de ingeniería.** Pendientes el despliegue real y las evidencias en consola AWS. La [licencia vigente](LICENSE) no concede uso comercial ni redistribución.

| Decisión | Qué revisar | Pregunta de aceptación |
|---|---|---|
| Exposición de red | [Rutas y subredes](architecture/diagrams/network.es.svg) | ¿Qué capas necesitan acceso saliente? |
| Autorización | [Políticas de identidad](docs/IAM-POLICIES.md) | ¿Quién revisa, despliega y retira recursos? |
| Auditoría y recuperación | [Operación](docs/OPERATIONS.md) | ¿Quién restaura el estado y verifica los registros? |
| Presupuesto | [Supuestos de costos](COST-ESTIMATION.md) | ¿Qué controles requieren financiación recurrente? |

## Arquitectura

![Arquitectura regional de la plataforma](architecture/diagrams/high-level.es.svg)

Bootstrap administra el estado S3 y los roles OIDC opcionales. La raíz de entorno administra la VPC y los controles regionales. Cada perfil usa una clave de estado independiente. Esta separación permite retirar un entorno conservando el almacén de estado y su historial de recuperación.

La red usa dos zonas de disponibilidad y capas pública, privada de aplicación y aislada de datos. La salida mediante NAT es opcional; las rutas de datos no incluyen salida predeterminada a Internet.

[Arquitectura y cinco diagramas](architecture/ARCHITECTURE.es.md) · [Decisiones](architecture/decisions/README.md) · [Integración de aplicaciones](examples/README.md)

## Inicio rápido

Revisa el [control de planes](scripts/check_plan.py) y ejecuta los casos sintéticos desde la raíz con Python 3.10 o posterior. La prueba funciona sin credenciales cloud.

~~~powershell
python -B -m unittest discover -s tests/unit -p test_plan_guard.py -v
~~~

Una sustitución debe detener un despliegue rutinario. Una solicitud de eliminación debe rechazar creaciones o actualizaciones. Antes de cualquier uso real, revisa la [configuración](docs/CONFIGURATION.md) y acuerda los [controles de despliegue](docs/DEPLOYMENT.md). El repositorio incluye scripts operativos capaces de modificar infraestructura.

## Capacidades y perfiles

- VPC IPv4, seis tablas de rutas, grupos de seguridad y opciones NAT por zona o compartidas.
- Estado S3 versionado, acceso mediante TLS y bloqueo nativo; roles OIDC separados y sujetos GitHub exactos.
- CloudTrail, Flow Logs, KMS, Config, GuardDuty y Security Hub CSPM configurables.
- Validación local, proveedores simulados y entrega mediante revisión de un plan guardado y cifrado.

| Perfil | Configuración de ejemplo | Uso previsto |
| --- | --- | --- |
| Starter | Red; presupuesto y auditoría opcionales | Entorno inicial con selección explícita de controles. |
| Professional | CloudTrail, KMS, Flow Logs, alarma CloudWatch y endpoint S3 | Base con auditoría y monitoreo. |
| Enterprise | Professional más GuardDuty, Config y Security Hub CSPM | Mayor cobertura regional de detección y postura. |

Todos los ejemplos mantienen NAT desactivado. Los perfiles comparten código y separan entradas y estado. Los servicios de cuenta existentes requieren una revisión de propiedad. [Configuración](docs/CONFIGURATION.md) · [Costos](COST-ESTIMATION.md)

## Seguridad y validación

**En cada cambio:** GitHub Actions ejecuta 8 pruebas del control de planes, pruebas Terraform simuladas, TFLint, Trivy y Gitleaks. [Ver los resultados](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

| Alcance de la evidencia | Resultado registrado |
|---|---|
| [Base de código pública](VALIDATION.md) | 5 pruebas Terraform simuladas históricas. Una ejecución Windows independiente aprobó los 8 casos actuales del control de planes. Checkov registró 103 aprobaciones y [14 hallazgos](docs/SCAN-FINDINGS.md). |
| RC.5 interna independiente, Windows x64 | 20 pruebas Python, 14 casos Terraform simulados y 21 comprobaciones criptográficas. Checkov registró 115 aprobaciones, 4 fallos y cero omisiones. |
| Validación pendiente | Revisar cobertura regional de GuardDuty, grupos de seguridad de las cargas y registros de tráfico Starter antes de la integración correspondiente. Sin aceptación AWS real ni productiva. |

La edición interna tiene herramientas propias y excepciones temporales. Sus resultados no certifican este árbol público. [Amenazas](docs/THREAT-MODEL.md) · [Operación](docs/OPERATIONS.md) · [Decisiones](architecture/decisions/README.md)

## Entrega y consultas comerciales

[Revisa el alcance del piloto](COMMERCIAL-BRIEF.es.md) para una cuenta y región. Indica el tipo de aplicación, los requisitos de auditoría y el presupuesto orientativo. Mantén en privado las credenciales, identificadores de cuenta, planes y estados.

[Consultar por una revisión de arquitectura](mailto:emanuelgm1998@gmail.com) · [Licencia vigente](LICENSE)

## Autor y credenciales

**Emanuel González Michea** &nbsp;·&nbsp; [GitHub](https://github.com/griffin-it-consulting) &nbsp;·&nbsp; [LinkedIn](https://www.linkedin.com/in/emanuel-gonzalez-michea/)

<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" height="40" alt="AWS Certified Developer – Associate" title="AWS Certified Developer – Associate"></a> &nbsp; <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" height="40" alt="CompTIA Security+ ce" title="CompTIA Security+ ce"></a>

<div align="center">

[Toda la serie](https://github.com/griffin-it-consulting#serie-de-arquitectura-aws) &nbsp;·&nbsp; [02 DevSecOps Platform](https://github.com/griffin-it-consulting/aws-devsecops-platform/blob/main/README.es.md) →

</div>
