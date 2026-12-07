# Полный список сервисов не обходимых для запуска в режиме Temporal сценария:

## Все сервисы являются заглушками и не реализуют полноценный контекст управления.
| Сервис | Назначение | Ссылка на репозиторй |
| --- | --- | --- |
|customer-profile-service|Сервис для управления ПДН карточек|https://github.com/SferaOne/customer-profile-service.git|
|inshurance-object-service|Сервис для управления объектами страхования|https://github.com/SferaOne/insurance-object-service.git|
|policy-draft-service|Сервис управления черновиками полисов|https://github.com/SferaOne/draft-service.git|
|policy-projector-service|Сервис проектор READ модель полиса|https://github.com/SferaOne/policy-consistency-poc.git|
|policy-writer-service|Сервис управления ЖЦ полиса. Реализует WRITE модель полиса|https://github.com/SferaOne/policy-consistency-poc.git|
|print-docx-service|Сервис рендерер docx из шаблонов размеченных jinja2|https://github.com/SferaOne/mioasis-docx.git|
|print-xlsx-service|Сервис рендерер xlsx из шаблонов размеченных jinja2|https://github.com/SferaOne/mioasis-xlsx.git|
|file-storage|Сервис фасад над s3/minio|https://github.com/SferaOne/file-stor-camel-.git|
|payment-gateway|Сервис платежного шлюза, генератор псевдоссылок на оплату|https://github.com/SferaOne/demetra-payment-poc.git|
|payment-intake|Сервис аллокации входящих платежей|https://github.com/SferaOne/demetra-payment-poc.git|
|refund-stub|Сервис заглушка для возвратов платежей|https://github.com/SferaOne/demetra-payment-poc.git|
|settlement-obligations|Сервис управления оплатными обязательствами|https://github.com/SferaOne/demetra-payment-poc.git|

## Docker каталоги
| Каталог | Назначение |
| --- | --- |
|/docker/minio/|Развертывание инстанса minio. Необходим для работы file-storage|
|/docker/nats/|Развертывание инстанса nats. Необходим как средство взаимодействия между сервисами|
|/docker/redis/|Развертывание инстанса redis. Необходим как средство взаимодействия между сервисами|
|/docker/sk-system/|Контейнер с jvm в котором можно собрать и запустить все описанные сервисы|
