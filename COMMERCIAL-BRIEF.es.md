# AWS Secure Cloud Foundation — ficha comercial

[English](COMMERCIAL-BRIEF.md) · [Documentación técnica](README.es.md) · [Comparar soluciones](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.es.md)

## Decisión de negocio

**Estandarizar una cuenta y región AWS antes de incorporar aplicaciones.**

Responsables de plataforma y consultores que necesitan una base revisable de red, identidad y auditoría.

## Piloto propuesto

Seleccionar una cuenta, una región y un perfil. Inventariar los servicios de seguridad existentes antes de decidir cuáles administrará el stack.

El comprador aporta la cuenta y región destino, los responsables de red y seguridad, los requisitos de auditoría y un límite mensual de costo operativo. El alcance y los entregables se acuerdan antes de intervenir su entorno.

| Entregable del piloto | Contenido que debe acordarse |
| --- | --- |
| Configuración de entorno | Entradas del perfil, CIDR, zonas, claves de estado y selección explícita de costos |
| Mapa de propiedad | Recursos creados por la base y servicios que conserva el comprador |
| Registro de aceptación | Validación local, tratamiento de hallazgos y plan autorizado de despliegue y recuperación |

## Evidencia disponible y aceptación pendiente

Terraform de bootstrap y entorno, módulos reutilizables, tres perfiles y guías operativas implementados. La validación histórica incluye cinco pruebas Terraform simuladas. Los ocho casos actuales del control de planes pasaron en Windows. Checkov mantiene 14 hallazgos sin resolver. El despliegue AWS real no está probado. [Consultar el registro técnico](README.es.md#seguridad-y-validación).

**Criterios propuestos para el entorno del comprador:** El perfil seleccionado valida; los conflictos de propiedad quedan resueltos; los hallazgos se corrigen o el comprador los acepta explícitamente; el despliegue autorizado comprueba red, entrega de logs y recuperación del estado.

## Límites del alcance

Una cuenta AWS comercial y una región por estado. La orquestación de una landing zone multicuenta, el alojamiento de aplicaciones y las políticas específicas de workloads requieren implementación adicional.

El comprador conserva el control de cuentas, datos, credenciales y autorizaciones. Deben acordarse responsables, costos AWS y de terceros, recuperación y tratamiento de defectos. La licencia vigente del repositorio determina los derechos actuales; servicios profesionales, hosting y soporte requieren términos separados. Este documento no fija precios, SLA ni garantiza ahorros o cumplimiento.

## Solicitar revisión

[Contacta a Griffin](mailto:emanuelgm1998@gmail.com) con el tipo de carga, las restricciones operativas y la evidencia deseada. Evita incluir datos privados de infraestructura.
