<img src="assets/banner.es.png" alt="Red de AWS auditada. Emanuel G. Michea, Cloud Engineer" width="100%">

# Red de AWS auditada: VPC, CloudTrail y KMS con Terraform

[English](README.md) · [![Pruebas](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

**Problema.** Antes de poner una aplicación en AWS hace falta una red ordenada y un registro de quién hizo qué.<br>
**Qué construí.** Una VPC con subredes separadas, auditoría cifrada, una alarma de tráfico rechazado y un control que frena planes peligrosos.<br>
**Tecnologías.** Terraform, VPC, CloudTrail, KMS, S3, CloudWatch, Python y GitHub Actions.<br>
**Resultado.** Desplegada en AWS con 42 recursos: la auditoría entregó sus archivos y el acceso público quedó bloqueado.<br>
**Límite.** No tuvo servidores ni tráfico, así que la alarma nunca llegó a activarse.

<a id="probada-en-aws"></a>

## Evidencia del despliegue

[![CloudShell muestra 42 recursos creados, la auditoría activa y el acceso público bloqueado](assets/aws-test/01-despliegue-y-controles.png)](assets/aws-test/01-despliegue-y-controles.png)

Prueba del 26 de diciembre de 2026, borrada el mismo día. La alarma aparece como `INSUFFICIENT_DATA`: existía, pero no recibió datos. También se ve un cambio pendiente en el cifrado del bucket. Ya está corregido en el código, sin volver a desplegar. [Registro](VALIDATION.md#aws-test--2026-12-26)

<a id="arquitectura"></a>

## Arquitectura

```mermaid
flowchart TB
    subgraph VPC[VPC en dos zonas]
        direction LR
        A["2 subredes<br/>públicas"] ~~~ B["2 subredes<br/>privadas"] ~~~ C["2 subredes de<br/>datos"]
    end
    CT["CloudTrail"] --> S3[("Bucket de<br/>auditoría")]
    K["Clave KMS con<br/>rotación"] --> S3
    VPC --> F["Registro de<br/>tráfico"]
    F -.-> AL["Alarma por<br/>tráfico<br/>rechazado"]
    T["Prueba<br/>temporal que<br/>genera<br/>rechazos"] -.-> VPC
    N["NAT"] -.-> VPC
    G["GitHub Actions<br/>con OIDC"] -.-> P["Plan revisado"]
    classDef propuesto stroke-dasharray: 5 5
    class T,N,G,P propuesto
```

Continuo: comprobado en AWS. Punteado: preparado en el código, sin comprobar en AWS. La alarma se creó, pero falta verla cambiar de estado.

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

---

**Emanuel G. Michea**, Cloud Engineer · [LinkedIn](https://www.linkedin.com/in/emanuel-g-michea-b6b202449/) · [Correo](mailto:emanuelgm1998@gmail.com) · Código [solo para evaluación](LICENSE)
