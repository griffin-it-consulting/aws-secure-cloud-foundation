<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.es.png" alt="AWS Secure Cloud Foundation" width="100%"></a>

# AWS Secure Cloud Foundation

**Acuerda la red, los permisos, los registros y el costo de tu cuenta de AWS antes de poner la primera aplicación.**

[![Estado de las pruebas](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

[Pruébala](#pruébala) &nbsp;·&nbsp; [Arquitectura](#arquitectura) &nbsp;·&nbsp; [Alcance](#alcance) &nbsp;·&nbsp; [Contacto](#contacto) &nbsp;·&nbsp; [English](README.md)

</div>

## El problema

Vas a poner aplicaciones en una cuenta de AWS. Antes de la primera, alguien tiene que decidir:

- ¿Qué se podrá alcanzar desde Internet y qué quedará aislado?
- ¿Quién puede revisar, aplicar o eliminar infraestructura?
- ¿Qué registros quedarán si hay un incidente?
- ¿Cuánto costará al mes cada control de seguridad?

Corregir estas decisiones con aplicaciones ya funcionando suele ser más difícil que acordarlas antes.

## Qué entrega esta demostración

Es una base de red, permisos y registros para una cuenta y una región de AWS, escrita en Terraform para revisarla antes de crearla.

| Pregunta | Qué puedes revisar |
| --- | --- |
| ¿Qué queda expuesto? | [Diagrama de red](architecture/diagrams/network.es.svg) con capas pública, privada y aislada para datos |
| ¿Quién puede cambiarla? | [Permisos separados](docs/IAM-POLICIES.md) para planificar y para desplegar |
| ¿Se puede borrar algo por error? | Un control que rechaza eliminaciones y reemplazos en un despliegue normal |
| ¿Cuánto costará? | Una [estimación mensual](COST-ESTIMATION.md) por perfil, con sus supuestos |
| ¿Qué sigue pendiente? | [14 hallazgos de seguridad](docs/SCAN-FINDINGS.md), explicados uno por uno |

## Pruébala

Prueba el control que protege contra eliminaciones accidentales. Se ejecuta en tu computador con Git y Python 3.10 o posterior. No hace falta una cuenta de AWS y no se crea nada en AWS.

**Windows (PowerShell)**

```powershell
git clone -c core.longpaths=true https://github.com/griffin-it-consulting/aws-secure-cloud-foundation.git
cd aws-secure-cloud-foundation
python -B -m unittest discover -s tests/unit -p test_plan_guard.py -v
```

**Linux (Bash)**

```bash
git clone https://github.com/griffin-it-consulting/aws-secure-cloud-foundation.git
cd aws-secure-cloud-foundation
python3 -B -m unittest discover -s tests/unit -p test_plan_guard.py -v
```

Verás ocho pruebas con planes ficticios. Una creación normal pasa. Un plan que reemplaza un recurso se detiene. Una solicitud de eliminación no puede crear ni modificar nada.

**No ejecutes los scripts de despliegue para probar.** El repositorio incluye scripts capaces de modificar infraestructura real. Lee antes la [guía de despliegue](docs/DEPLOYMENT.md).

## Arquitectura

![Base regional de AWS: red, permisos, registros y estado](architecture/diagrams/high-level.es.svg)

La red usa dos zonas de disponibilidad y tres capas. Las rutas de la capa de datos no incluyen salida predeterminada a Internet. El historial de Terraform se guarda aparte, para conservarlo aunque se retire el entorno.

[Arquitectura y cinco diagramas](architecture/ARCHITECTURE.es.md) · [Decisiones de diseño](architecture/decisions/README.md) · [Modelo de amenazas](docs/THREAT-MODEL.md)

<details>
<summary><b>Detalles técnicos</b></summary>

- **Red.** VPC IPv4, seis tablas de rutas, grupos de seguridad que niegan por defecto y NAT opcional, compartido o por zona.
- **Estado.** S3 con versiones, solo TLS y bloqueo nativo.
- **Permisos.** Roles de GitHub (OIDC) separados, limitados al perfil y al repositorio.
- **Registros y detección.** CloudTrail, Flow Logs, KMS, Config, GuardDuty y Security Hub CSPM, según el perfil.
- **Entrega.** Aprobación de un plan guardado y cifrado.
- **Versiones.** Terraform 1.17.1 y proveedor AWS 6.28.0.

| Perfil | Qué incluye el ejemplo | Costo mensual modelado |
| --- | --- | ---: |
| Starter | Red. Presupuesto y auditoría opcionales | USD 0,03 |
| Professional | CloudTrail, KMS, Flow Logs, alarma y endpoint de S3 | USD 6,64 |
| Enterprise | Professional más GuardDuty, Config y Security Hub CSPM | USD 13,44 |

Son subtotales para us-east-1 con uso bajo, sin NAT y con precios revisados el 3 de diciembre de 2026. No son una cotización. Un NAT agrega cerca de USD 36,50 al mes por zona, antes del tráfico. [Supuestos y exclusiones](COST-ESTIMATION.md)

[Configuración](docs/CONFIGURATION.md) · [Operación](docs/OPERATIONS.md) · [Conectar aplicaciones](examples/README.md)

</details>

## Probada en AWS

El 26 de diciembre de 2026 este código se desplegó en una cuenta de AWS del autor, se probó y se eliminó el mismo día. La prueba cubrió el perfil Professional, sin NAT. Usó datos ficticios y no es un proyecto de un cliente.

| Qué se probó | Resultado |
| --- | --- |
| Red | Una VPC con seis subredes en dos zonas de disponibilidad |
| Auditoría | CloudTrail activo y con archivos de registro entregados en el bucket |
| Protección | Bucket cifrado con su propia clave, acceso público bloqueado y rotación de clave activa |
| Alarma | Creada y activa para el tráfico rechazado |
| Eliminación | 42 recursos creados y 42 eliminados |

**Qué corrigió la prueba.** La prueba mostró que Terraform siempre indicaba un cambio pendiente en el cifrado del bucket. Esta versión declara el ajuste que faltaba. Esa corrección pasa las pruebas simuladas, pero no se ha aplicado en AWS.

![Despliegue y comprobación de controles](assets/aws-test/01-despliegue-y-controles.png)

<div align="center"><sub>Despliegue y comprobación de controles</sub></div>

<details>
<summary><b>Todos los pantallazos de la consola (11)</b></summary>

Los recuadros grises ocultan el número de cuenta y el usuario.

![Red VPC](assets/aws-test/02-red-vpc.png)

<div align="center"><sub>Red VPC</sub></div>

![Seis subredes en dos zonas](assets/aws-test/03-subredes.png)

<div align="center"><sub>Seis subredes en dos zonas</sub></div>

![Auditoría de CloudTrail](assets/aws-test/04-auditoria-cloudtrail.png)

<div align="center"><sub>Auditoría de CloudTrail</sub></div>

![Registros entregados](assets/aws-test/05-registros-entregados.png)

<div align="center"><sub>Registros entregados</sub></div>

![Bucket de auditoría](assets/aws-test/06-bucket-auditoria.png)

<div align="center"><sub>Bucket de auditoría</sub></div>

![Acceso público bloqueado](assets/aws-test/07-acceso-publico-bloqueado.png)

<div align="center"><sub>Acceso público bloqueado</sub></div>

![Clave de cifrado](assets/aws-test/08-clave-cifrado.png)

<div align="center"><sub>Clave de cifrado</sub></div>

![Alarma de CloudWatch](assets/aws-test/09-alarma.png)

<div align="center"><sub>Alarma de CloudWatch</sub></div>

![Todo eliminado. Los dos grupos de registros que quedan existían antes de la prueba](assets/aws-test/10-eliminado.png)

<div align="center"><sub>Todo eliminado. Los dos grupos de registros que quedan existían antes de la prueba</sub></div>

![Sin buckets](assets/aws-test/11-sin-buckets.png)

<div align="center"><sub>Sin buckets</sub></div>

</details>

Funcionó durante una prueba breve. Eso no la deja lista para producción. [Condiciones y registro completo](VALIDATION.md#aws-test--2026-12-26)

## Alcance

**Esto es una demostración con datos ficticios.** Las cuentas, planes y configuraciones son ejemplos. No provienen de un cliente y este repositorio no presenta resultados de clientes.

**Qué se validó.** El 25 de diciembre de 2026, GitHub Actions aprobó [ocho pruebas del control de planes y cinco de Terraform](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51781387539) con un proveedor AWS simulado. En el [análisis de seguridad](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51781387571), Trivy no encontró problemas altos o críticos y Gitleaks no encontró secretos. Las mismas comprobaciones se ejecutan en cada cambio.

**Qué sigue pendiente.** Checkov, un analizador de seguridad para Terraform, registra 103 comprobaciones aprobadas y [14 fallidas](docs/SCAN-FINDINGS.md). GitHub Actions muestra ese resultado, pero no bloquea los cambios por él. Antes de usar esta base, hay que corregir o aceptar cada hallazgo.

**Qué no se ha probado en AWS**

- El bootstrap del estado, los perfiles Starter y Enterprise ni el NAT.
- Registros de tráfico con contenido: no había máquinas que generaran tráfico.
- El acceso de GitHub a AWS (OIDC). Los workflows de plan y despliegue no tienen ejecuciones registradas.
- La recuperación del estado y de los registros.

**Otros límites**

- Cubre una cuenta y una región por estado. No organiza varias cuentas.
- Hay que revisar la cobertura regional de GuardDuty, los grupos de seguridad de cada aplicación y si Starter necesita registros de tráfico.
- Los scripts de despliegue no se han ejecutado, ni en Windows ni en Linux.
- No garantiza el cumplimiento de una norma.

**Costos y seguridad.** Las pruebas en tu computador no generan cargos de AWS. Desplegar esta base sí generaría cargos para el dueño de la cuenta, y una alerta de presupuesto avisa pero no detiene el gasto. Mantén en privado credenciales, identificadores de cuenta, planes y estados. [Seguridad](SECURITY.md)

[Registro completo de validación](VALIDATION.md)

## Contacto

**Siguiente paso: una revisión de la base de tu cuenta de AWS.** Puede empezar con una cuenta y una región. El resultado puede ser una configuración propuesta, un mapa de responsables y una lista de lo que falta resolver. [Escribe para pedir una revisión](mailto:emanuelgm1998@gmail.com) e indica qué aplicación vas a poner, qué auditoría necesitas y tu presupuesto mensual.

Alcance, precio y soporte se acuerdan por separado. Este repositorio no incluye un servicio gestionado ni un acuerdo de nivel de servicio (SLA). El proyecto es independiente y no está afiliado a AWS ni avalado por AWS.

[Piloto propuesto](COMMERCIAL-BRIEF.es.md) · [Comparar las demostraciones AWS](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.es.md) · [Versión 1.0.0 (preliminar)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/releases/tag/v1.0.0-candidate)

**Licencia.** [Solo evaluación](LICENSE). Puedes leer el código y probarlo para evaluarlo. El uso comercial, el uso en producción y la redistribución requieren un acuerdo escrito con el autor. No es una licencia de código abierto.

## Autor

**Emanuel González Michea** &nbsp;·&nbsp; [GitHub](https://github.com/griffin-it-consulting) &nbsp;·&nbsp; [LinkedIn](https://www.linkedin.com/in/emanuel-gonzalez-michea/)

<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" height="40" alt="AWS Certified Developer – Associate" title="AWS Certified Developer – Associate"></a> &nbsp; <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" height="40" alt="CompTIA Security+ ce" title="CompTIA Security+ ce"></a>

<div align="center">

Más demostraciones: [DevSecOps Platform](https://github.com/griffin-it-consulting/aws-devsecops-platform/blob/main/README.es.md) &nbsp;·&nbsp; [Container Platform](https://github.com/griffin-it-consulting/aws-container-platform/blob/main/README.es.md) &nbsp;·&nbsp; [Ver todas](https://github.com/griffin-it-consulting)

</div>
