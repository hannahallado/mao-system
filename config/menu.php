<?php


return [
    ['type' => 'link', 'label' => 'Dashboard',  'path' => '/home',       'icon' => 'grid-1x2'],

    ['type' => 'link', 'label' => 'Registry',   'path' => '/farmers',    'icon' => 'people',  'match' => ['/profiles']],

    ['type' => 'link', 'label' => 'Resources',  'path' => '/resources',  'icon' => 'basket'],

    ['type' => 'link', 'label' => 'GIS Map',    'path' => '/map',        'icon' => 'geo-alt'],

    ['type' => 'link', 'label' => 'Monitoring', 'path' => '/monitoring', 'icon' => 'activity'],

    ['type' => 'link', 'label' => 'Programs',   'path' => '/programs',   'icon' => 'hand-thumbs-up', 'match' => ['/assistance', '/beneficiaries']],

    ['type' => 'link', 'label' => 'Reports',    'path' => '/reports',    'icon' => 'bar-chart-line'],

    ['type' => 'link', 'section' => 'Other', 'label' => 'System', 'path' => '/system', 'icon' => 'gear', 'roles' => ['agriculturist']],
];
