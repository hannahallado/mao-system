<?php

class ReportController extends Controller
{
    private function catalogue(): array
    {
        return require BASE_PATH . '/config/reports.php';
    }


    private function allSlugs(): array
    {
        $slugs = [];
        foreach ($this->catalogue() as $group) {
            foreach ($group['reports'] as $slug => $_) {
                $slugs[] = $slug;
            }
        }
        return $slugs;
    }


    public function index(): void
    {
        $catalogue = $this->catalogue();
        $allSlugs  = $this->allSlugs();
        $firstSlug = $allSlugs[0] ?? null;


        $activeSlug = (string) ($this->input('report', '') ?: $firstSlug);
        $reportData = $this->loadReport($activeSlug, $catalogue, $_GET);

        $this->view('reports/index', [
            'title'       => 'Reports',
            'catalogue'   => $catalogue,
            'allSlugs'    => $allSlugs,
            'activeSlug'  => $activeSlug,
            'reportData'  => $reportData,
            'searchValue' => mb_substr(trim((string) ($_GET['search'] ?? '')), 0, 80),
            'settings'    => Setting::all(),
            'breadcrumbs' => [['Home', '/home'], ['Reports', null]],
            'scripts'     => ['js/reports.js'],
        ]);
    }


    public function show(string $slug): void
    {
        $catalogue = $this->catalogue();
        $found     = false;
        foreach ($catalogue as $group) {
            if (isset($group['reports'][$slug])) {
                $found = true;
                break;
            }
        }
        if (!$found || !isset(ReportService::DEFINITIONS[$slug])) {
            abort(404);
        }


        $qs = array_merge($_GET, ['report' => $slug]);
        unset($qs['report']);
        $params = http_build_query(array_filter(['report' => $slug] + $qs));
        $this->redirect('/reports?' . $params);
    }


    public function group(string $group): void
    {
        $this->redirect('/reports');
    }


    private function loadReport(string $slug, array $catalogue, array $input): array
    {
        $report = null;
        foreach ($catalogue as $group) {
            if (isset($group['reports'][$slug])) {
                $report = [
                    'title'       => $group['reports'][$slug][0],
                    'description' => $group['reports'][$slug][1],
                    'group'       => $group['title'],
                ];
                break;
            }
        }

        if (!$report || !isset(ReportService::DEFINITIONS[$slug])) {
            return ['report' => null, 'slug' => $slug, 'rows' => [], 'columns' => [], 'filters' => [], 'missing' => []];
        }

        $missing = ReportService::missingTables($slug);
        $filters = ReportService::cleanFilters($slug, $input);
        $data    = $missing ? ['rows' => [], 'columns' => []] : ReportService::run($slug, $filters);

        return [
            'report'  => $report,
            'slug'    => $slug,
            'filters' => $filters,
            'missing' => $missing,
            'rows'    => $data['rows'],
            'columns' => $data['columns'],
        ];
    }
}
