<?php

class StyleGuideController extends Controller
{
    public function index(): void
    {
        $this->view('styleguide/index', [
            'title'       => 'UI Kit',
            'breadcrumbs' => [['Home', '/home'], ['UI Kit', null]],
            'menu_active' => '/home',
        ]);
    }
}
