<?php

class NotificationController extends Controller
{

    public function open(): void
    {
        $item = NotificationService::find((string) $this->input('key', ''));
        if (!$item) {
            $this->redirect('/home');
        }
        NotificationService::markRead([$item['key']]);
        $this->redirect($item['url']);
    }


    public function readAll(): void
    {
        NotificationService::markRead(array_column(NotificationService::forCurrentUser(), 'key'));
        $back = (string) $this->input('back', '/home');

        $this->redirect(preg_match('#^/(?!/)[A-Za-z0-9/_\-?=&.%]*$#', $back) ? $back : '/home');
    }
}
