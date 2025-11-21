function fn() {
  var config = {};
  config.baseUrl = 'https://demoqa.com';
  
  var init = karate.callSingle('helpers/generate-user.feature');
  config.username = init.username;
  config.password = init.password;
  config.userId = init.userId;
  config.token = init.token;

  return config;
}
