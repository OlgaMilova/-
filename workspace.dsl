workspace "Запись на приём" "C4-контекст для практики 01: модуль электронной записи" {

    model {
        patient   = person "Пациент"    "Записывается на приём через приложение / кол-центр / госуслуги"
        registrar = person "Регистратор" "Корректирует расписание в АРМ"
        doctor    = person "Врач"        "Видит расписание в АРМ врача"

        appointment = softwareSystem "Модуль электронной записи" "Часть МИС поликлиники — проектируемый модуль" "Target"

        gosuslugi = softwareSystem "Госуслуги"     "Альтернативный канал записи"
        tfoms     = softwareSystem "ТФОМС"         "Проверка действия полиса ОМС"
        sms       = softwareSystem "СМС-шлюз"      "Доставка СМС-уведомлений"
        push      = softwareSystem "Push-шлюз"     "Доставка push в мобильное приложение"
        fer       = softwareSystem "ФЭР / ЕГИСЗ"   "Федеральная электронная регистратура"

        patient    -> appointment "Записывается / выбирает слот"          "HTTPS"
        gosuslugi  -> appointment "Передаёт запись с портала"             "SOAP"
        registrar  -> appointment "Корректирует расписание"               "Web UI (АРМ)"
        doctor     -> appointment "Видит расписание"                      "Web UI (АРМ)"
        appointment -> tfoms      "Проверяет полис ОМС"                   "SOAP"
        appointment -> sms        "Отправляет СМС-подтверждение и напоминание" "SMPP"
        appointment -> push       "Отправляет push-напоминание"           "HTTPS"
        appointment -> fer        "Передаёт сведения о посещении"         "CDA R2 / SOAP"
        sms        -> patient     "Доставляет СМС"
        push       -> patient     "Доставляет push"
    }

    views {
        systemContext appointment "Context" "Контекст модуля записи: акторы и интеграции" {
            include *
            autoLayout lr
        }

        styles {
            element "Person" {
                shape Person
                background #08427B
                color #ffffff
            }
            element "Software System" {
                background #999999
                color #ffffff
            }
            element "Target" {
                background #1168BD
                color #ffffff
            }
        }
    }
}
