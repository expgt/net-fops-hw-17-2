# Домашнее задание к занятию 11 «Teamcity» - Розаев А.Ю.

## Подготовка к выполнению

1. В Yandex Cloud создан новый инстанс (4CPU4RAM) на основе образа `jetbrains/teamcity-server`.

![1_1](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_1_1.png)

2. Выполнена первоначальная настройка teamcity.

![1_2](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_1_2.png)

3. Создан ещё один инстанс (2CPU4RAM) на основе образа `jetbrains/teamcity-agent`. К нему прописана переменная окружения `SERVER_URL: "http://<teamcity_url>:8111"`.

![1_3](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_1_3.png)

4. Авторизован агент.

![1_4](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_1_4.png)

5. Сделан fork [репозитория](https://github.com/aragastmatb/example-teamcity).

6. Создана VM (2CPU4RAM) и запущен [playbook](./infrastructure).

![1_6_1](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_1_6_1.png)

![1_6_2](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_1_6_2.png)

---

## Основная часть

1. Создан новый проект в teamcity на основе fork.

![2_1](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_1.png)

2. Сделан autodetect конфигурации.

![2_2](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_2.png)

3. Сохранены необходимые шаги, запущена первая сборка master.

![2_3](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_3.png)

4. Поменяны условия сборки: если сборка по ветке `master`, то должен происходит `mvn clean deploy`, иначе `mvn clean test`.

![2_4_1](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_4_1.png)

![2_4_2](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_4_2.png)

![2_4_3](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_4_3.png)

5. Для deploy загружен [settings.xml](./teamcity/settings.xml) в набор конфигураций maven у teamcity, предварительно записаны туда креды для подключения к nexus.

![2_5_1](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_5_1.png)

![2_5_2](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_5_2.png)

6. В pom.xml поменяны ссылки на репозиторий и nexus.

![2_6](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_6.png)

7. Запустищена сборка по master - всё успешно и артефакт появился в nexus.

![2_7](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_7.png)

8. Произведена миграция `build configuration` в репозиторий.

![2_8_1](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_8_1.png)

![2_8_2](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_8_2.png)

9. Создана отдельная ветка `feature/add_reply` в репозитории.

![2_9](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_9.png)

10. Написан новый метод для класса Welcomer: метод возвращает произвольную реплику, содержащую слово `hunter`.

![2_10](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_10.png)

11. Тест дополнен для нового метода на поиск слова `hunter` в новой реплике.

![2_11](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_11.png)

12. Выполене push всех изменений в новую ветку репозитория.

![2_12](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_12.png)

13. Сборка самостоятельно запустилась, тесты прошли успешно.

![2_13](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_13.png)

14. Внесены изменения из произвольной ветки `feature/add_reply` в `master` через `Merge`.

![2_14](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_14.png)

15. Собранного артефакта в сборке по ветке `master` нет.

![2_15](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_15.png)

16. Конфигурацию настроена так, чтобы она собирала `.jar` в артефакты сборки.

![2_16](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_16.png)

17. Проведена повторная сборка мастера - сборка прошла успешно и артефакты собраны.

![2_17](https://github.com/expgt/net-fops-hw-17-2/blob/main/17_2_2_17.png)

18. Конфигурация в репозитории содержит все настройки конфигурации из teamcity.

[cofig](https://github.com/expgt/example-teamcity/blob/master/.teamcity/Netology/buildTypes/Netology_Build.xml)

19. Cсылка на репозиторий.

[example-teamcity](https://github.com/expgt/example-teamcity)

---
