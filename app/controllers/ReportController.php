<?php
/** Process 6.0 - Reports Center: two-panel split layout. */
class ReportController extends Controller
{
    private function catalogue(): array
    {
        return require BASE_PATH . '/config/reports.php';
    }

    /** Build a flat ordered list of all slugs (used for "Report N / Total"). */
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

    /**
     * Reports index: show the split layout with the first report pre-loaded,
     * or whichever report is active if the user came from a direct link.
     */
    public function index(): void
    {
        $catalogue = $this->catalogue();
        $allSlugs  = $this->allSlugs();
        $firstSlug = $allSlugs[0] ?? null;

        // If a slug is passed as a query param (AJAX or direct link), use it
        $activeSlug = (string) ($this->input('report', '') ?: $firstSlug);
        $reportData = $this->loadReport($activeSlug, $catalogue, $_GET);

        $this->view('reports/index', [
            'title'       => 'Reports',
            'catalogue'   => $catalogue,
            'allSlugs'    => $allSlugs,
            'activeSlug'  => $activeSlug,
            'reportData'  => $reportData,
            'settings'    => Setting::all(),
            'breadcrumbs' => [['Home', '/home'], ['Reports', null]],
            'scripts'     => ['js/reports.js'],
        ]);
    }

    /**
     * Individual report URL (backward compat + direct linking).
     * Redirects to the split layout with the report pre-selected.
     */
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

        // Build query string preserving any filters
        $qs = array_merge($_GET, ['report' => $slug]);
        unset($qs['report']); // remove then re-add to keep it first
        $params = http_build_query(array_filter(['report' => $slug] + $qs));
        $this->redirect('/reports?' . $params);
    }

    /** Old group pages. */
    public function group(string $group): void
    {
        $this->redirect('/reports');
    }

    // ------------------------------------------------------------------ helper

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
