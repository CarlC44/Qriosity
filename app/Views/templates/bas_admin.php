<!-- ===== fin du contenu de la page ===== -->
            </div>
        </div>
    </main>

    <!-- ##### Pied de page ##### -->
    <footer class="app-footer">
        <div class="float-end d-none d-sm-inline">Back office</div>
        <strong>L'Art du son</strong> — Exposition Hip-Hop &amp; RnB
        <!-- Template AdminLTE (MIT) — crédit à garder -->
        <span class="text-body-secondary ms-2 small">· Thème <a href="https://adminlte.io" class="text-decoration-none" rel="noopener">AdminLTE</a></span>
    </footer>
</div>

<!-- Scripts : barre de défilement, Bootstrap 5, AdminLTE -->
<script src="https://cdn.jsdelivr.net/npm/overlayscrollbars@2.16.0/browser/overlayscrollbars.browser.es6.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.min.js"></script>
<script src="<?= base_url('boostrap2/js/adminlte.js') ?>"></script>
<script>
    // Barre de défilement du menu latéral (désactivée sur mobile)
    document.addEventListener('DOMContentLoaded', function () {
        const menu = document.querySelector('.sidebar-wrapper');
        if (menu && window.innerWidth > 992 && globalThis.OverlayScrollbarsGlobal?.OverlayScrollbars) {
            OverlayScrollbarsGlobal.OverlayScrollbars(menu, {
                scrollbars: { theme: 'os-theme-light', autoHide: 'leave', clickScroll: true }
            });
        }
    });
</script>
</body>
</html>