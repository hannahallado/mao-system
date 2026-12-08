<?php


$router->get('/login',   'AuthController@showLogin', ['public' => true]);
$router->post('/login',  'AuthController@login',     ['public' => true]);
$router->post('/logout', 'AuthController@logout');


$router->get('/account/password',  'AccountController@showChangePassword');
$router->post('/account/password', 'AccountController@changePassword');
$router->post('/account/profile',  'AccountController@updateProfile');
$router->post('/account/avatar',   'AccountController@uploadAvatar');
$router->get('/account/avatar',    'AccountController@serveAvatar');
$router->get('/account',           'AccountController@profile');


$router->get('/',     'LandingController@index', ['public' => true]);
$router->get('/home', 'HomeController@index');


$router->get('/notifications/open',      'NotificationController@open');
$router->post('/notifications/read-all', 'NotificationController@readAll');


$router->get('/ui-kit', 'StyleGuideController@index');


$router->get('/farmers',                  'FarmerController@index');
$router->get('/farmers/create',           'FarmerController@create');
$router->post('/farmers',                 'FarmerController@store');
$router->post('/farmers/import',          'FarmerController@importProfiles');
$router->post('/farmers/check-duplicate', 'FarmerController@checkDuplicate');
$router->get('/farmers/{id}',             'FarmerController@show');
$router->get('/farmers/{id}/photo',       'FarmerController@photo');
$router->get('/farmers/{id}/edit',        'FarmerController@edit');
$router->post('/farmers/{id}',            'FarmerController@update');
$router->post('/farmers/{id}/delete',     'FarmerController@delete');


$router->get('/resources',                     'ModuleController@resources');
$router->post('/resources/{tab}',              'ModuleController@resourcesStore');
$router->post('/resources/{tab}/{id}/delete',  'ModuleController@resourcesDelete');
$router->post('/resources/{tab}/{id}',         'ModuleController@resourcesUpdate');

foreach (['/farms', '/fishery', '/livestock', '/equipment', '/organizations'] as $old) {
    $router->get($old, 'ModuleController@legacy');
    $router->get($old . '/{x}', 'ModuleController@legacy');
}


$router->get('/map', 'MapController@index');
$router->get('/map/farms', 'MapController@farms');
$router->get('/map/fishery', 'MapController@fishery');


$router->get('/monitoring',                    'ModuleController@monitoring');
foreach (['/monitoring/production', '/monitoring/damage', '/monitoring/training'] as $old) {
    $router->get($old, 'ModuleController@legacy');
    $router->get($old . '/{x}', 'ModuleController@legacy');
}
$router->post('/monitoring/{tab}',             'ModuleController@monitoringStore');
$router->post('/monitoring/{tab}/{id}/delete', 'ModuleController@monitoringDelete');
$router->post('/monitoring/{tab}/{id}',        'ModuleController@monitoringUpdate');


$router->get('/programs',              'ProgramController@index');
$router->get('/programs/create',       'ProgramController@create', ['roles' => ['agriculturist']]);
$router->post('/programs',             'ProgramController@store',  ['roles' => ['agriculturist']]);
$router->get('/programs/{id}',         'ProgramController@show');
$router->get('/programs/{id}/edit',    'ProgramController@edit',   ['roles' => ['agriculturist']]);
$router->post('/programs/{id}',        'ProgramController@update', ['roles' => ['agriculturist']]);
$router->post('/programs/{id}/delete', 'ProgramController@delete', ['roles' => ['agriculturist']]);

$router->get('/beneficiaries/search',                    'BeneficiaryController@search');
$router->get('/programs/{id}/beneficiaries',             'BeneficiaryController@index');
$router->get('/programs/{id}/beneficiaries/options',     'BeneficiaryController@options');
$router->post('/programs/{id}/beneficiaries',            'BeneficiaryController@add');
$router->post('/programs/{id}/beneficiaries/{bid}/status', 'BeneficiaryController@status');
$router->post('/programs/{id}/beneficiaries/{bid}/remove', 'BeneficiaryController@remove');

$router->get('/assistance',                       'AssistanceController@index');
$router->get('/assistance/create',                'AssistanceController@create');
$router->post('/assistance/check-duplicate',      'AssistanceController@checkDuplicate');
$router->get('/assistance/programs/{id}/types',   'AssistanceController@programTypes');
$router->post('/assistance',                      'AssistanceController@store');
$router->get('/assistance/history',               'AssistanceController@history');
$router->get('/profiles/{id}/assistance-history', 'AssistanceController@profileHistory');
$router->get('/farmers/{id}/assistance-history',  'AssistanceController@profileHistory');
$router->get('/assistance/{id}',                   'AssistanceController@show');
$router->get('/assistance/{id}/edit',              'AssistanceController@edit');
$router->post('/assistance/{id}',                  'AssistanceController@update');
$router->post('/assistance/{id}/delete',           'AssistanceController@delete', ['roles' => ['agriculturist']]);


$router->get('/reports',                'ReportController@index');
$router->get('/reports/group/{group}',  'ReportController@group');
$router->get('/reports/{slug}',         'ReportController@show');


$agri = ['roles' => ['agriculturist']];
$router->get('/system',                    'SystemController@index',        $agri);
$router->post('/system/users',             'SystemController@storeUser',    $agri);
$router->post('/system/users/{id}/status', 'SystemController@toggleUser',   $agri);
$router->post('/system/users/{id}',        'SystemController@updateUser',   $agri);
$router->post('/system/backup',            'SystemController@backup',       $agri);
$router->post('/system/settings',          'SystemController@saveSettings', $agri);
foreach (['/system/users', '/system/users/create', '/system/access-control', '/system/backup', '/system/settings'] as $old) {
    $router->get($old, 'SystemController@legacy', $agri);
}
