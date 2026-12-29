# Comprobar que la alarma se activa

En la prueba de AWS del 26 de diciembre de 2026 la alarma existía, pero se quedó en `INSUFFICIENT_DATA`: nada había producido tráfico rechazado. Este procedimiento la activa. **Está preparado y probado en local. No se ha ejecutado en AWS.** [English version](ALARM-TEST.md)

## Cómo funciona

1. Una instancia temporal `t4g.nano` arranca en la subred privada de aplicación, con el grupo de seguridad que niega todo.
2. Cada minuto intenta 150 puertos distintos de una dirección privada. El grupo de seguridad los rechaza todos.
3. VPC Flow Logs debería guardar un registro `REJECT` por puerto. El filtro los cuenta.
4. La alarma pasa a `ALARM` cuando un período de cinco minutos tiene 100 o más.
5. Tras unos 10 minutos la instancia se elimina sola y la alarma debería volver a `OK`.

No tiene dirección pública, ni clave, ni ruta a Internet. No ataca nada: los paquetes no salen de la interfaz de red de la instancia.

## Antes de empezar

Necesitas el perfil Professional o Enterprise desplegado, permiso del dueño de la cuenta y una sesión temporal de AWS. El costo es una instancia pequeña y su disco durante menos de media hora, más los registros. Revisa antes los precios vigentes.

## Ejecutarla

Comprueba el filtro con un registro de ejemplo. Esta llamada no crea nada:

```sh
aws logs test-metric-filter --filter-pattern "[version, account_id, interface_id, srcaddr, dstaddr, srcport, dstport, protocol, packets, bytes, start, end, action = REJECT, log_status = OK]" \
  --log-event-messages "2 000000000000 eni-00112233 10.41.0.70 10.41.0.250 40000 20001 6 1 60 1766750000 1766750060 REJECT OK"
```

Toma la subred y el grupo de seguridad de `terraform output network`. Luego inicia el generador y observa la alarma:

```sh
terraform -chdir=tests/alarm init
terraform -chdir=tests/alarm apply -var account_id=CUENTA -var region=us-east-1 \
  -var subnet_id=SUBRED_APP -var security_group_id=GRUPO_APP
python3 scripts/watch_alarm.py --alarm NOMBRE-professional-rejected-flows --region us-east-1
terraform -chdir=tests/alarm destroy -var account_id=CUENTA -var region=us-east-1 \
  -var subnet_id=SUBRED_APP -var security_group_id=GRUPO_APP
```

`target_ip` debe pertenecer a la VPC. El valor por defecto corresponde al ejemplo Professional, `10.41.0.0/16`.

## Aceptar o rechazar

- [ ] `test-metric-filter` devuelve una coincidencia.
- [ ] El observador termina con `"alarm_reached": true` y `"recovered": true`.
- [ ] Si `alarm_topic_arn` está configurado, llega la notificación.
- [ ] La instancia queda `terminated` y `destroy` termina.

Si la alarma no se activa, busca primero registros `REJECT` en el grupo de Flow Logs. Si existen, revisa el filtro. Si no, revisa la subred y el grupo de seguridad.
