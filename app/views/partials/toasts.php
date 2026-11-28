<?php
/**
 * Flash messages for the main layout, shown as toasts by public/assets/js/toast.js.
 * Without JavaScript the same messages show as alerts (noscript).
 */
$toasts = pull_flashes();
if (!$toasts) {
    return;
}
$toastData = array_map(fn ($f) => [
    'type'    => (string) $f['type'],
    'title'   => isset($f['title']) ? (string) $f['title'] : null,
    'message' => (string) $f['message'],
], $toasts);
?>
<script type="application/json" id="flashToasts"><?= json_encode($toastData, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?></script>
<noscript>
    <?php foreach ($toasts as $f): ?>
        <div class="alert alert-<?= e($f['type']) ?>" role="alert"><?= e($f['message']) ?></div>
    <?php endforeach; ?>
</noscript>
