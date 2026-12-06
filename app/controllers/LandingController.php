<?php

class LandingController extends Controller
{
    public function index(): void
    {
        if (Auth::check()) {
            $this->redirect('/home');
        }


        $showSplash = !isset($_GET['login']);

        $this->view('landing/index', ['showSplash' => $showSplash], null);
    }
}
