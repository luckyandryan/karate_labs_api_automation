Feature: DemoQA Bookstore API - Sequential tests

  Background:
    * url baseUrl
    * def username = karate.get('username')
    * def password = karate.get('password')
    * def userId = karate.get('userId')
    * def token = karate.get('token')

  # USER TESTS
  Scenario: USER-001 Create user successfully
    Given path 'Account','v1','User'
    And request { userName: '#(username)', password: '#(password)' }
    When method post
    Then status 201

    * def createUserResp = response
    * match createUserResp.userID != null
    * match createUserResp.username == username
    * karate.set('userId', createUserResp.userID)

  Scenario: USER-002 Create user - duplicate username returns 406
    Given path 'Account','v1','User'
    And request { userName: '#(username)', password: '#(password)' }
    When method post
    Then status 406
    * match response.code == '1204'
    * match response.message == 'User exists!'

  Scenario: USER-003 Create user with weak password returns 400
    Given path 'Account','v1','User'
    And request { userName: 'user_weak', password: '123' }
    When method post
    Then status 400
    * match response.code == '1300'
    * match response.message == 'Passwords must have at least one non alphanumeric character, one digit (\'0\'-\'9\'), one uppercase (\'A\'-\'Z\'), one lowercase (\'a\'-\'z\'), one special character and Password must be eight characters or longer.'

  # AUTH TESTS
  Scenario: AUTH-001 Generate token using valid credentials
    Given path 'Account','v1','GenerateToken'
    And request { userName: '#(username)', password: '#(password)' }
    When method post
    Then status 200

    * def gen = response
    * karate.set('token', gen.token)

  Scenario: AUTH-002 Generate token with incorrect password returns failure body
    Given path 'Account','v1','GenerateToken'
    And request { userName: '#(username)', password: 'WrongPass123!' }
    When method post
    Then status 200
    * match response.token == null
    * match response.expires == null
    * match response.status == 'Failed'
    * match response.result == 'User authorization failed.'

  Scenario: AUTH-003 Login successfully with created user
    Given path 'Account','v1','Login'
    And request { userName: '#(username)', password: '#(password)' }
    When method post
    Then status 200

    * karate.set('userId', response.userId)
    * karate.set('token', response.token)

  Scenario: AUTH-004 Login invalid password returns fail body
    Given path 'Account','v1','Login'
    And request { userName: '#(username)', password: 'Invalid123!' }
    When method post
    Then status 200
    * assert response == '' || response == null

  Scenario: AUTH-005 Check authorization status
    Given path 'Account','v1','Authorized'
    And header Authorization = 'Bearer ' + token
    And request { userName: '#(username)', password: '#(password)' }
    When method post
    Then status 200

  # BOOK TESTS
  Scenario: BOOK-001 Get list of all books
    Given path 'BookStore','v1','Books'
    When method get
    Then status 200
    * def booksResp = response
    * match booksResp.books == '#array'
    * assert booksResp.books.length > 0
    * match each booksResp.books contains { isbn: '#string', title: '#string', author: '#string' }

  Scenario: BOOK-002 Get book by valid ISBN
    Given path 'BookStore','v1','Book'
    And param ISBN = '9781449325862'
    When method get
    Then status 200
    * def bookResp = response
    * match bookResp.isbn == '9781449325862'
    * match bookResp.title == 'Git Pocket Guide'
    * match bookResp.subTitle == 'A Working Introduction'
    * match bookResp.author == 'Richard E. Silverman'
    * match bookResp.publish_date == '2020-06-04T08:48:39.000Z'
    * match bookResp.publisher == 'O\'Reilly Media'
    * match bookResp.pages == 234
    * match bookResp.description contains 'This pocket guide is the perfect on-the-job companion to Git'
    * match bookResp.website == 'http://chimera.labs.oreilly.com/books/1230000000561/index.html'

  Scenario: BOOK-003 Get book by invalid ISBN returns 400
    Given path 'BookStore','v1','Book'
    And param ISBN = 'invalid'
    When method get
    Then status 400
    * match response.code == '1205'
    * match response.message == 'ISBN supplied is not available in Books Collection!'

  Scenario: BOOK-004 Add book without token returns 401
    Given path 'BookStore','v1','Books'
    And request { userId: '#(userId)', collectionOfIsbns: [{ isbn: '9781449325862' }] }
    When method post
    Then status 401
    * match response.code == '1200'
    * match response.message == 'User not authorized!'
