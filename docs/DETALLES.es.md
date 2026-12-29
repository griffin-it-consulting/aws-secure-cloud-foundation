# Red de AWS auditada con Terraform

[English](DETAILS.md)

> Esta página conserva el detalle de la versión probada el 26 de diciembre de 2026. Los cambios posteriores están en el [registro de validación](../VALIDATION.md), en inglés. Empieza por el [README](../README.es.md) para ver el resumen.

## Probada en AWS

CloudTrail entregó los registros en S3. El bucket de auditoría tenía activos **los cuatro bloqueos de acceso público** y usaba cifrado KMS.

26 dic 2026 · AWS CloudShell · `us-east-1` · Código base [`956248a`](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/commit/956248aadd006e6f8d151929c8a79a0f6517d538)

<p><a href="../assets/aws-test-4k/01-despliegue-y-controles.png">
  <picture>
    <source media="(max-width: 700px)" srcset="../assets/evidence-mobile-es.svg">
    <img src="../assets/evidence-es.svg" width="100%" alt="Resumen de la prueba · AMAZON S3 · 4 / 4 bloqueos activos. Cifrado del bucket AWS KMS. Rotación de clave Activa. Registros de flujo Activos.">
  </picture>
</a></p>

[Captura original · 1280 × 511](https://raw.githubusercontent.com/griffin-it-consulting/aws-secure-cloud-foundation/main/assets/aws-test/01-despliegue-y-controles.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-secure-cloud-foundation) · [Registro de validación](../VALIDATION.md#aws-test--2026-12-26)

<a id="aws-4k"></a>

### Capturas de AWS en 4K

Las ampliaciones tienen 3840 píxeles de ancho y conservan la proporción y el encuadre mediante interpolación Lanczos, sin IA generativa. Para verificar el contenido, consulta el PNG original.

| Captura | PNG original | Ampliación 4K |
| --- | --- | --- |
| Controles del bucket de auditoría | [1280 × 511](../assets/aws-test/01-despliegue-y-controles.png) | [3840 × 1533](../assets/aws-test-4k/01-despliegue-y-controles.png) |
| Red VPC | [1305 × 755](../assets/aws-test/02-red-vpc.png) | [3840 × 2222](../assets/aws-test-4k/02-red-vpc.png) |
| Seis subredes en dos zonas | [1568 × 626](../assets/aws-test/03-subredes.png) | [3840 × 1533](../assets/aws-test-4k/03-subredes.png) |
| Auditoría de CloudTrail | [1305 × 755](../assets/aws-test/04-auditoria-cloudtrail.png) | [3840 × 2222](../assets/aws-test-4k/04-auditoria-cloudtrail.png) |
| Archivos de CloudTrail en S3 | [1568 × 626](../assets/aws-test/05-registros-entregados.png) | [3840 × 1533](../assets/aws-test-4k/05-registros-entregados.png) |
| Bucket de auditoría | [1305 × 755](../assets/aws-test/06-bucket-auditoria.png) | [3840 × 2222](../assets/aws-test-4k/06-bucket-auditoria.png) |
| Acceso público bloqueado | [1305 × 755](../assets/aws-test/07-acceso-publico-bloqueado.png) | [3840 × 2222](../assets/aws-test-4k/07-acceso-publico-bloqueado.png) |
| Clave de cifrado | [1305 × 755](../assets/aws-test/08-clave-cifrado.png) | [3840 × 2222](../assets/aws-test-4k/08-clave-cifrado.png) |
| Alarma de CloudWatch | [1305 × 755](../assets/aws-test/09-alarma.png) | [3840 × 2222](../assets/aws-test-4k/09-alarma.png) |
| Eliminación de recursos con Terraform | [1568 × 626](../assets/aws-test/10-eliminado.png) | [3840 × 1533](../assets/aws-test-4k/10-eliminado.png) |
| Sin buckets | [1305 × 755](../assets/aws-test/11-sin-buckets.png) | [3840 × 2222](../assets/aws-test-4k/11-sin-buckets.png) |

<details>
<summary><b>Ver las 11 capturas originales</b></summary>

**01 · Controles del bucket de auditoría**

[![CloudShell registra cuatro valores True para el bloqueo público, rotación activa y cero pasarelas NAT.](../assets/aws-test/01-despliegue-y-controles.png)](../assets/aws-test-4k/01-despliegue-y-controles.png)

[PNG · 1280 × 511](../assets/aws-test/01-despliegue-y-controles.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-secure-cloud-foundation)

**02 · Archivos de CloudTrail en S3**

[![Archivos de CloudTrail en S3](../assets/aws-test/05-registros-entregados.png)](../assets/aws-test-4k/05-registros-entregados.png)

[PNG · 1568 × 626](../assets/aws-test/05-registros-entregados.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-secure-cloud-foundation/2)

**03 · Eliminación de recursos con Terraform**

[![Eliminación de recursos con Terraform](../assets/aws-test/10-eliminado.png)](../assets/aws-test-4k/10-eliminado.png)

[PNG · 1568 × 626](../assets/aws-test/10-eliminado.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-secure-cloud-foundation/3)

**Otras capturas**

- [Red VPC](../assets/aws-test/02-red-vpc.png) · 1305 × 755
- [Seis subredes en dos zonas](../assets/aws-test/03-subredes.png) · 1568 × 626
- [Auditoría de CloudTrail](../assets/aws-test/04-auditoria-cloudtrail.png) · 1305 × 755
- [Bucket de auditoría](../assets/aws-test/06-bucket-auditoria.png) · 1305 × 755
- [Acceso público bloqueado](../assets/aws-test/07-acceso-publico-bloqueado.png) · 1305 × 755
- [Clave de cifrado](../assets/aws-test/08-clave-cifrado.png) · 1305 × 755
- [Alarma de CloudWatch](../assets/aws-test/09-alarma.png) · 1305 × 755
- [Sin buckets](../assets/aws-test/11-sin-buckets.png) · 1305 × 755

</details>

- **Red** · Seis subredes en dos zonas de disponibilidad. [Registro](../VALIDATION.md#aws-test--2026-12-26)
- **Limpieza** · 42 recursos creados y 42 eliminados con Terraform. [Captura](../assets/aws-test/10-eliminado.png)
- **Seguridad** · Checkov, Trivy y Gitleaks. El informe de referencia documenta 14 comprobaciones fallidas en Checkov. [Análisis](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/52077180464) · [Hallazgos](SCAN-FINDINGS.md)

> **Límite de la prueba.** La alarma seguía en `INSUFFICIENT_DATA`. Falta verificar su activación. [Alcance](#alcance)

<details>
<summary><b>Resultados y condiciones de la prueba</b></summary>

**El bucket de auditoría tenía los cuatro bloqueos de acceso público activos.** CloudShell también confirmó el cifrado con AWS KMS y la rotación de la clave. El perfil Professional se probó sin NAT. La alarma aún indicaba `INSUFFICIENT_DATA`, por lo que esta captura no demuestra que se haya disparado.

| Qué se probó | Resultado |
| --- | --- |
| Red | Una VPC con seis subredes en dos zonas de disponibilidad |
| Auditoría | CloudTrail activo y con archivos de registro entregados en el bucket |
| Protección | Bucket cifrado con su propia clave, acceso público bloqueado y rotación de clave activa |
| Alarma | Configurada para tráfico rechazado. Estado observado en la captura inicial `INSUFFICIENT_DATA` |
| Eliminación | 42 recursos creados y 42 eliminados |

Prueba temporal en la cuenta del autor con datos de demostración. El entorno se retiró el mismo día. El registro de validación detalla los ajustes de la copia de prueba y los recursos eliminados.

El plan posterior al despliegue indicó un cambio pendiente en el cifrado de S3. La corrección se validó con pruebas simuladas y queda pendiente de verificación en AWS.

</details>

### Verificación en GitHub Actions

[Pruebas automatizadas](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/52077180489) · [Seguridad](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/52077180464) · [19edde5](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/commit/19edde5303553c16a87dc88ff28548278013e4a6)

<details>
<summary><b>Ejecución de referencia y metodología</b></summary>

**GitHub Actions** · [Validación de Terraform y pruebas del control de planes](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51960453831) · [35b7171](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/commit/35b71711e0166163e64e057175743d5c18b9a395)

Estas comprobaciones no despliegan recursos. La captura de CloudShell corresponde a una prueba independiente.

</details>

## Arquitectura

![Dos zonas de disponibilidad con subredes públicas, de aplicación y de datos. CloudTrail archiva eventos en S3. Flow Logs alimenta una alarma independiente en CloudWatch.](../assets/architecture-es.svg)

**¿Se entregaron los registros?** Los objetos de CloudTrail llegaron a S3. La alarma de tráfico opera por separado y su estado inicial fue `INSUFFICIENT_DATA`.

**Próxima validación.** Generar tráfico de prueba autorizado y comprobar el registro, la métrica y la transición de la alarma en la misma ventana.

[Vista de arquitectura](../assets/architecture-es.svg) · [Código](../terraform/modules/logging/main.tf) · [Monitoreo](../terraform/modules/monitoring/main.tf) · [Ver captura relacionada](../assets/aws-test/05-registros-entregados.png)

La red usa dos zonas de disponibilidad y tres capas. Las rutas de la capa de datos no incluyen salida predeterminada a Internet. El historial de Terraform se guarda aparte, para conservarlo aunque se retire el entorno.

[Arquitectura y cinco diagramas](../architecture/ARCHITECTURE.es.md) · [Decisiones de diseño](../architecture/decisions/README.md) · [Modelo de amenazas](THREAT-MODEL.md) · [Vista general](../architecture/diagrams/high-level.es.svg)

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

Son subtotales para us-east-1 con uso bajo, sin NAT y con precios revisados el 3 de diciembre de 2026. No son una cotización. Un NAT agrega cerca de USD 36,50 al mes por zona, antes del tráfico. [Supuestos y exclusiones](../COST-ESTIMATION.md)

[Configuración](CONFIGURATION.md) · [Operación](OPERATIONS.md) · [Conectar aplicaciones](../examples/README.md)

</details>

<details>
<summary><b>Problema, decisiones y entregables</b></summary>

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
| ¿Qué queda expuesto? | [Diagrama de red](../architecture/diagrams/network.es.svg) con capas pública, privada y aislada para datos |
| ¿Quién puede cambiarla? | [Permisos separados](IAM-POLICIES.md) para planificar y para desplegar |
| ¿Se puede borrar algo por error? | Un control que rechaza eliminaciones y reemplazos en un despliegue normal |
| ¿Cuánto costará? | Una [estimación mensual](../COST-ESTIMATION.md) por perfil, con sus supuestos |
| ¿Qué sigue pendiente? | [14 hallazgos de seguridad](SCAN-FINDINGS.md), explicados uno por uno |

</details>

## Pruébala

Ejecuta las pruebas locales del control de planes de Terraform para comprobar qué cambios de eliminación y reemplazo detecta.

<details>
<summary><b>Reproducir la prueba local paso a paso</b></summary>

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

**No ejecutes los scripts de despliegue para probar.** El repositorio incluye scripts capaces de modificar infraestructura real. Lee antes la [guía de despliegue](DEPLOYMENT.md).

</details>

## Alcance

[Registro completo de validación](../VALIDATION.md) · Cobertura, riesgos y comprobaciones pendientes

<details>
<summary><b>Cobertura, validaciones anteriores y limitaciones</b></summary>

**Esto es una demostración con datos ficticios.** Las cuentas, planes y configuraciones son ejemplos. No provienen de un cliente y este repositorio no presenta resultados de clientes.

**Qué se validó.** El 25 de diciembre de 2026, GitHub Actions aprobó [ocho pruebas del control de planes y cinco de Terraform](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51781387539) con un proveedor AWS simulado. En el [análisis de seguridad](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51781387571), Trivy no encontró problemas altos o críticos y Gitleaks no encontró secretos. Las mismas comprobaciones se ejecutan en cada cambio.

**Qué sigue pendiente.** Checkov, un analizador de seguridad para Terraform, registra 103 comprobaciones aprobadas y 14 fallidas, ahora [11](SCAN-FINDINGS.md). GitHub Actions bloquea cualquier hallazgo nuevo. Antes de usar esta base, hay que corregir o aceptar cada hallazgo.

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

**Costos y seguridad.** Las pruebas en tu computador no generan cargos de AWS. Desplegar esta base sí generaría cargos para el dueño de la cuenta, y una alerta de presupuesto avisa pero no detiene el gasto. Mantén en privado credenciales, identificadores de cuenta, planes y estados. [Seguridad](../SECURITY.md)

</details>
