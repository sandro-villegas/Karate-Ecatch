function fn() {   
  
   
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  } 
  var config = {
   
	  apiUrl: 'https://conduit-api.bondaracademy.com/api/',
    apiUrlEcatch: 'https://ec-qa-colsubsidio-auth.ecatchbpm.com/api/v7/auth',
    apiUrl_ia_Base:'https://ec-qa-colsubsidio-api-cols-tramites.ecatchbpm.com',
    ApiPrueba: ''
  }

if (env == 'dev') {
  // config.userEmail = 'kar1@test.com';
  config.id = 'bnUpHXfAL9O0Xrj50t624Lxgfm7UHDkRAe2EeB9kC2FwoW72jRjaZHVfmqwGtPgHE270eSdJYzYCT6kCUPfcwriVcPAUTpjDkg1SP7+ihZn9HdmeXoUyB/pJIvheNiaRJ5R4xXM0s5NgzU48w6NmqkN6NtU+wGJB3Z/vLkvN5fY=';
  config.password = 'iSafIfAUsLdIq2sgVik6dSh2WNkoCebPIJMi/1TpLPqBkSpVbeQ3aWteBrGG9VUKcIAIi7tTpCAWzis1e+YMyQMf8NJhvn756M6Yod3Y1CBwGQc38lu11ZDpwXDdI6bMux6Hq/fPq5qvtkigpBy4n3yRLjKndULqCO8mmiar6SU=';
  config.client_id = 9926;
  config.host_name='hostname';
  config.domain='/tramites';
  // config.userPassword = 'Karate123';
  // config.ApiPrueba = 'https://jsonplaceholder.typicode.com/posts';
}

  if (env == 'qa') {
    config.userEmail = 'karate2-2@test.com'
    config.userPassword = 'Karate456'
  }

// ✅ Generar un UUID global disponible en todos los features
  config.myId = java.util.UUID.randomUUID() + '';

  karate.log('UUID generado globalmente:', config.myId);
  return config;
}