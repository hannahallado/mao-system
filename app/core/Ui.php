<?php


class Ui
{

    private const STATUS_TYPES = [
        'active' => 'success', 'approved' => 'success', 'served' => 'success', 'completed' => 'success', 'ongoing' => 'info',
        'inactive' => 'muted', 'planned' => 'muted', 'identified' => 'muted', 'archived' => 'muted',
        'transferred' => 'warning', 'pending' => 'warning', 'validated' => 'info',
        'deceased' => 'danger', 'removed' => 'danger', 'rejected' => 'danger',
    ];

    public static function badge(string $text, string $type = 'muted'): string
    {
        return '<span class="badge badge-soft-' . e($type) . '">' . e($text) . '</span>';
    }

    public static function statusBadge(string $status, ?string $label = null): string
    {
        $type = self::STATUS_TYPES[strtolower($status)] ?? 'muted';
        return self::badge($label ?? ucfirst($status), $type);
    }


    public static function pageHead(string $title, ?string $subtitle = null, string $actionsHtml = ''): string
    {
        $html  = '<div class="page-head"><div><h1>' . e($title) . '</h1>';
        $html .= $subtitle ? '<p class="page-sub">' . e($subtitle) . '</p>' : '';
        $html .= '</div>';
        $html .= $actionsHtml !== '' ? '<div class="page-actions">' . $actionsHtml . '</div>' : '';
        return $html . '</div>';
    }

    public static function emptyState(string $title, string $message = '', string $actionHtml = '', string $icon = 'inbox'): string
    {
        return '<div class="empty-state"><span class="empty-icon" aria-hidden="true"><i class="bi bi-' . e($icon) . '"></i></span>'
            . '<div class="empty-title">' . e($title) . '</div>'
            . ($message !== '' ? '<p class="mb-2">' . e($message) . '</p>' : '')
            . '</div>';
    }


    public static function tableCardHeader(string $title, string $actionsHtml = ''): string
    {
        return '<div class="table-card-header">'
            . '<span class="table-card-title">' . e($title) . '</span>'
            . ($actionsHtml !== '' ? '<div class="table-card-actions">' . $actionsHtml . '</div>' : '')
            . '</div>';
    }


    public static function filterBar(string $action, array $fields, array $values = [], string $class = ''): string
    {
        $html = '<form method="get" action="' . e(url($action)) . '" class="filter-bar'
            . ($class !== '' ? ' ' . e($class) : '') . '" data-auto-submit role="search">';
        $active = false;
        foreach ($fields as $f) {
            $name = $f['name'];
            $val  = (string) ($values[$name] ?? '');
            $active = $active || $val !== '';
            if (($f['type'] ?? 'select') === 'search') {
                $html .= '<div class="filter-field"><label class="filter-label" for="filter_search">' . e($f['label'] ?? 'Search records') . '</label>'
                    . '<div class="filter-search"><i class="bi bi-search" aria-hidden="true"></i>'
                    . '<input type="search" class="form-control" id="filter_search" name="' . e($name) . '" value="' . e($val)
                    . '" placeholder="' . e($f['placeholder'] ?? 'Search records…') . '" aria-label="' . e($f['placeholder'] ?? 'Search') . '"></div></div>';
                continue;
            }
            if (($f['type'] ?? '') === 'date') {
                $html .= '<div class="filter-field"><label class="filter-label" for="filter_' . e($name) . '">' . e($f['label'] ?? $name) . '</label>'
                    . '<input type="date" class="form-control" id="filter_' . e($name) . '" name="' . e($name) . '" value="' . e($val) . '"></div>';
                continue;
            }
            $allLabel = (string) ($f['all'] ?? 'All');
            $fieldLabel = $f['label'] ?? (trim(preg_replace('/^All\s+/i', '', $allLabel) ?: $name));
            $html .= '<div class="filter-field"><label class="filter-label" for="filter_' . e($name) . '">' . e($fieldLabel) . '</label>'
                . '<select class="form-select" id="filter_' . e($name) . '" name="' . e($name) . '" aria-label="' . e($allLabel) . '">';
            $html .= '<option value="">' . e(ucwords($allLabel)) . '</option>';
            foreach ($f['options'] as $optValue => $label) {
                $sel = ((string) $optValue === $val) ? ' selected' : '';
                $html .= '<option value="' . e($optValue) . '"' . $sel . '>' . e($label) . '</option>';
            }
            $html .= '</select></div>';
        }
        $html .= '<a class="btn btn-sm btn-outline-danger filter-clear" href="' . e(url($action)) . '"><i class="bi bi-x-lg" aria-hidden="true"></i> Clear filters</a>';
        return $html . '</form>';
    }


    public static function dataTable(array $columns, array $rows, array $options = []): string
    {
        if (!$rows) {
            return '<div class="table-wrap">' . ($options['empty'] ?? self::emptyState('No records found')) . '</div>';
        }
        $html = '<div class="table-wrap"><div class="table-scroll"><table class="table table-hover"><thead><tr>';
        foreach ($columns as $c) {
            $html .= '<th' . (!empty($c['class']) ? ' class="' . e($c['class']) . '"' : '') . '>' . e($c['label']) . '</th>';
        }
        $html .= '</tr></thead><tbody>';
        foreach ($rows as $row) {
            $html .= '<tr>';
            foreach ($columns as $c) {
                $cell = isset($c['render']) ? $c['render']($row) : e($row[$c['key']] ?? '');
                $html .= '<td' . (!empty($c['class']) ? ' class="' . e($c['class']) . '"' : '') . '>' . $cell . '</td>';
            }
            $html .= '</tr>';
        }
        return $html . '</tbody></table></div></div>';
    }


    public static function action(string $label, string $icon, array $attrs = []): string
    {
        $danger = !empty($attrs['danger']);
        $aria   = (string) ($attrs['aria'] ?? $label);
        unset($attrs['danger'], $attrs['aria']);
        $tag = isset($attrs['href']) ? 'a' : 'button';
        if ($tag === 'button') {
            $attrs['type'] ??= 'button';
        }
        $html = '<' . $tag . ' class="btn-icon-action' . ($danger ? ' is-danger' : '') . '" aria-label="' . e($aria) . '"';
        foreach ($attrs as $k => $v) {
            $html .= ' ' . e((string) $k) . '="' . e((string) $v) . '"';
        }
        return $html . '><i class="bi bi-' . e($icon) . '" aria-hidden="true"></i><span class="btn-label">' . e($label) . '</span></' . $tag . '>';
    }


    public static function actions(string ...$items): string
    {
        return '<div class="row-actions">' . implode('', array_filter($items, fn ($i) => $i !== '')) . '</div>';
    }


    public static function pagination(array $page, string $path, array $query = []): string
    {
        if ($page['total'] === 0) {
            return '';
        }
        unset($query['page']);
        $from = ($page['page'] - 1) * $page['per_page'] + 1;
        $to   = min($page['total'], $page['page'] * $page['per_page']);
        $link = fn (int $n) => e(url($path) . '?' . http_build_query($query + ['page' => $n]));

        $html  = '<div class="list-footer">';


        $html .= '<span class="list-footer-count">Showing ' . $from . '&ndash;' . $to . ' of ' . number_format($page['total']) . ' record' . ($page['total'] !== 1 ? 's' : '') . '</span>';


        $html .= '<nav class="page-nav" aria-label="Pagination">';
        $html .= '<a class="page-nav-btn' . ($page['page'] <= 1 ? ' disabled' : '') . '"'
               . ($page['page'] > 1 ? ' href="' . $link($page['page'] - 1) . '"' : '')
               . ' aria-label="Previous page">'
               . '&lsaquo; Previous'
               . '</a>';
        $html .= '<span class="page-nav-label">Page <strong>' . $page['page'] . '</strong> of ' . $page['pages'] . '</span>';
        $html .= '<a class="page-nav-btn' . ($page['page'] >= $page['pages'] ? ' disabled' : '') . '"'
               . ($page['page'] < $page['pages'] ? ' href="' . $link($page['page'] + 1) . '"' : '')
               . ' aria-label="Next page">'
               . 'Next &rsaquo;'
               . '</a>';
        $html .= '</nav>';

        return $html . '</div>';
    }


    private static function fieldWrap(string $col, string $inner): string
    {
        return '<div class="' . e($col) . '">' . $inner . '</div>';
    }

    private static function label(string $name, string $label, bool $required): string
    {
        return '<label class="form-label" for="f_' . e($name) . '">' . e($label)
            . ($required ? ' <span class="text-danger">*</span>' : '') . '</label>';
    }

    private static function feedback(string $name): string
    {
        $err = errors($name);
        return $err
            ? '<span id="f_' . e($name) . '_feedback"><div class="invalid-feedback d-block">' . e($err) . '</div></span>'
            : '';
    }


    public static function input(string $name, string $label, array $o = []): string
    {
        $value = old($name, $o['value'] ?? '');
        $cls   = 'form-control' . (errors($name) ? ' is-invalid' : '');
        $aria = '';
        if (errors($name)) {
            $aria = ' aria-describedby="f_' . e($name) . '_feedback"';
        }
        $in = '<input class="' . $cls . '" id="f_' . e($name) . '" name="' . e($name) . '" type="' . e($o['type'] ?? 'text') . '"'
            . $aria
            . ' value="' . e($value) . '"'
            . (!empty($o['placeholder']) ? ' placeholder="' . e($o['placeholder']) . '"' : '')
            . (!empty($o['maxlength']) ? ' maxlength="' . (int) $o['maxlength'] . '"' : '')
            . (!empty($o['inputmode']) ? ' inputmode="' . e($o['inputmode']) . '"' : '')
            . (isset($o['min']) ? ' min="' . e($o['min']) . '"' : '')
            . (!empty($o['max']) ? ' max="' . e($o['max']) . '"' : '')
            . (!empty($o['step']) ? ' step="' . e($o['step']) . '"' : '')
            . (!empty($o['readonly']) ? ' readonly' : '') . '>';
        return self::fieldWrap($o['col'] ?? 'col-md-6',
            self::label($name, $label, !empty($o['required'])) . $in . self::feedback($name));
    }


    public static function select(string $name, string $label, array $options, array $o = []): string
    {

        $isMultiple = !empty($o['multiple']);
        $fieldName = $isMultiple ? $name : $name;
        $value = old($fieldName, $o['value'] ?? '');


        if (!is_array($value)) {
            $value = $value !== '' ? [(string) $value] : [];
        }

        $cls   = 'form-select' . (errors($fieldName) ? ' is-invalid' : '');
        $in    = '<select class="' . $cls . '" id="f_' . e($fieldName) . '" name="' . e($fieldName) . '"'
            . (!empty($o['searchable']) ? ' size="6" data-profile-searchable hidden' : '')
            . ($isMultiple ? ' multiple' : '') . '>';

        if (!$isMultiple) {
            $in .= '<option value=""></option>';
        }

        foreach ($options as $v => $text) {
            if ((string) $v === '') {
                continue;
            }
            $selected = in_array((string) $v, array_map('strval', $value)) ? ' selected' : '';
            $in .= '<option value="' . e($v) . '"' . $selected . '>' . e($text) . '</option>';
        }
        $in .= '</select>';
        if (!empty($o['searchable'])) {
            $selectedLabel = $value ? (string) ($options[$value[0]] ?? '') : '';
            $in = '<div class="profile-searchable-select">'
                . '<input type="search" class="form-control" value="' . e($selectedLabel) . '" placeholder="Search profiles by name" aria-label="Search ' . e($label) . ' by name" aria-autocomplete="list" aria-expanded="false" aria-controls="f_' . e($fieldName) . '" autocomplete="off" data-profile-search>'
                . $in
                . '<div class="form-text" data-profile-search-empty hidden>No profiles match that name.</div>'
                . '</div>';
        }
        return self::fieldWrap($o['col'] ?? 'col-md-6',
            self::label($fieldName, $label, !empty($o['required'])) . $in . self::feedback($fieldName));
    }

    public static function textarea(string $name, string $label, array $o = []): string
    {
        $cls = 'form-control' . (errors($name) ? ' is-invalid' : '');
        $in  = '<textarea class="' . $cls . '" id="f_' . e($name) . '" name="' . e($name) . '" rows="' . (int) ($o['rows'] ?? 3) . '">'
            . e(old($name, $o['value'] ?? '')) . '</textarea>';
        return self::fieldWrap($o['col'] ?? 'col-12',
            self::label($name, $label, !empty($o['required'])) . $in . self::feedback($name));
    }

    public static function sectionIcon(string $title): string
    {
        $title = strtolower($title);
        $icons = [
            'personal' => 'person-lines-fill',
            'who received what' => 'box-seam',
            'address' => 'geo-alt-fill',
            'profile type' => 'person-badge',
            'registry number' => '123',
            'schedule' => 'calendar3',
            'target' => 'bullseye',
            'assistance' => 'boxes',
            'release' => 'box-arrow-up-right',
            'office' => 'building',
            'signator' => 'pen',
            'report' => 'file-earmark-text',
            'crop' => 'sun',
            'account' => 'person-gear',
            'role' => 'shield-check',
            'security' => 'shield-lock',
            'progress' => 'graph-up-arrow',
            'program' => 'clipboard2-check',
            'beneficiar' => 'people',
            'distribution' => 'box-seam',
            'recent' => 'clock-history',
            'livelihood' => 'briefcase-fill',
            'organization' => 'building',
        ];
        foreach ($icons as $keyword => $icon) {
            if (str_contains($title, $keyword)) {
                return $icon;
            }
        }
        return 'card-text';
    }

    public static function sectionHeading(string $title): string
    {
        return '<span class="card-title-icon"><i class="bi bi-' . e(self::sectionIcon($title))
            . '" aria-hidden="true"></i><span>' . e($title) . '</span></span>';
    }


    public static function section(string $title, string $innerHtml, ?string $hint = null): string
    {
        return '<section class="form-section"><div class="form-section-title">' . self::sectionHeading($title) . '</div>'
            . ($hint ? '<p class="text-muted small mb-3" style="margin-top:-6px;">' . e($hint) . '</p>' : '')
            . '<div class="row g-3">' . $innerHtml . '</div></section>';
    }


    public static function detailList(array $pairs): string
    {
        $html = '<dl class="detail-list">';
        foreach ($pairs as $label => $value) {
            $text = is_callable($value) ? $value() : e(($value === null || $value === '') ? '—' : $value);
            $html .= '<div><dt>' . e($label) . '</dt><dd>' . $text . '</dd></div>';
        }
        return $html . '</dl>';
    }
}
