

## ТЕЛЕФОНИЯ



# `telephony` -> `data-orchestrator.data-orchestrator.svc.cluster.local:port/telephony/incoming_call_detected`
Телефония задетектила исходящий вызов
```python
request = {
  "phone": "",
  "gateway": ""
}
```
```python
response = {
  "call_id": "", # индетефикатор по которому будет отсылаться результаты звонка
  "scenario_unique_hash": "",
  "instructions": "Openai struct",
  "conversation": "Openai struct"
}
```

# Внимание
Теперь в телефонию посылается запрос на обработку только одного телефона, то есть очередь и `dialing_intensity` должен реализовывать `data-orchestrator` 

Когда выполняется этот метод звонок начинается немедленно

Учитывайте то что даже если метод выдал `FREESWITCH_ERROR` или `UNEXPECTED_ERROR` это не гарантирует того что звонок был не начат, потому что это freeswitch

Ответ на этот метод максимум может занимать 10 мин (в среднем 2 мин) так что не забудьте выставить таймаут в 10 мин при запросе

# `data-orchestrator` -> `tapi.tapi.svc.cluster.local:9846/v2/outgoing_call_request`
```python
request = {
  "phone": "",
  "gateway": ""
}
```
```python
response = {
  "status": "ANSWER | NO_ANSWER | ORCHESTRATOR_DENIED | TRUNK_ERROR | FREESWITCH_ERROR | UNEXPECTED_ERROR",
  "details": "Строка для дебага просто запишите в бд"
}
```
`ORCHESTRATOR_DENIED` - возникает в случае если транк не найден в методе при обращении к методу который будет ниже

если в течении 10 минут метод не вернул результат запиши `TAPI_ERROR`

# `tapi` -> `data-orchestrator.data-orchestrator.svc.cluster.local:port/telephony/give_me_trunks`

Здесь ты даешь фрисвичу транки которые можно использовать для входящих и исхожящих звонках, 
если транк будет не найден при запросе `/v2/outgoing_call_request` то будет `ORCHESTRATOR_DENIED`
```python
request = {}
```

```python
response = {
  "trunks": [{
    "gateway": "",
    "username": "",
    "password": "",
    "from_user": "",
    "from_domain": "",
    "proxy": "обычно всегда совпадает с from_domain"
  }]
}
```






# При окончании звонка



# `audio-core` -> `data-orchestrator.data-orchestrator.svc.cluster.local:port/telephony/audio_dialog_end`
```python
_ = {
  "call_id": "",
  "duration": 1.00,
  "export_s3_path": "",  # s
  "dialog": [
    {
      "role": "",
      "text": "",
      "time": ""
    }
  ],
  "debug": {} # надо сохранять в бд для того что бы я мог потом продебажить звонок
}
```
