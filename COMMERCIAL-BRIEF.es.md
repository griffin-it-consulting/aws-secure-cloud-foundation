# AWS Secure Cloud Foundation — piloto propuesto

[English](COMMERCIAL-BRIEF.md) · [Ver la demostración](README.es.md) · [Comparar las demostraciones AWS](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.es.md)

Para equipos que van a poner aplicaciones en una cuenta de AWS y quieren ordenar antes la red, los permisos y los registros.

## Qué decides con el piloto

**¿Qué base necesita esta cuenta antes de la primera aplicación?**

1. Elegimos una cuenta, una región y un nivel de partida.
2. Revisamos qué servicios de seguridad ya existen, para no duplicarlos.
3. Definimos la red, los permisos, los registros y el costo mensual.
4. Decidimos qué hallazgos corregir y cuáles aceptar.

## Qué recibes

| Entregable | Está completo cuando |
| --- | --- |
| Configuración propuesta | Incluye red, permisos, registros y costo mensual estimado |
| Mapa de responsables | Cada recurso tiene un dueño, también los que ya existían |
| Lista de pendientes | Cada hallazgo está corregido o tiene una decisión escrita |

Son entregables propuestos. El alcance final, el precio y los plazos se acuerdan por escrito antes de empezar.

## Qué necesito de ti

- La región y el tipo de aplicación que vas a poner.
- Los registros que exige tu auditoría.
- Un límite de gasto mensual.

No envíes contraseñas, claves de acceso ni datos de clientes. Tú conservas el control de tus cuentas y autorizas cada cambio.

## Qué está probado y qué no

En GitHub Actions pasan ocho pruebas del control de planes y cinco pruebas de Terraform simuladas. El perfil Professional se desplegó una vez en una cuenta de AWS del autor, se probó y se eliminó el mismo día. Checkov mantiene [14 hallazgos documentados](docs/SCAN-FINDINGS.md). [Registro de validación](VALIDATION.md)

## Qué queda fuera

La organización de varias cuentas, el alojamiento de aplicaciones y las políticas propias de cada una. El despliegue en tu cuenta se acuerda aparte.

El piloto no garantiza ahorros ni el cumplimiento de una norma, y no incluye soporte continuo ni un acuerdo de nivel de servicio (SLA). Los cargos de AWS y de otros proveedores son del dueño de la cuenta. El uso comercial del código requiere un acuerdo aparte.

## Siguiente paso

[Contacta a Emanuel González Michea](mailto:emanuelgm1998@gmail.com) e indica qué aplicación vas a poner, qué auditoría necesitas y tu presupuesto mensual.
