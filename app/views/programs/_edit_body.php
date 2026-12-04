<?php
/** Edit modal body (loaded by list-modals.js from /programs/{id}/edit, or
 *  rendered server-side on the list after a failed save).
 *  Vars: $program (stored values + allocations), $assistanceTypes. */
echo partial('programs/_form', ['program' => $program, 'assistanceTypes' => $assistanceTypes]);
