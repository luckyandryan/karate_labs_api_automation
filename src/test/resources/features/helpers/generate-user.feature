Feature: Generate dynamic credentials

Scenario:
    * def rand = Math.floor(Math.random() * 1000000)
    * def username = 'lucky_' + rand
    * def password = 'Pass@' + rand
    * def creds = { username: '#(username)', password: '#(password)' }
    * karate.set('username', username)
    * karate.set('password', password)
    * print 'Generated credentials:', username, password
    * def result = creds
