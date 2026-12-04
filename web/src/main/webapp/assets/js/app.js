/* Comportamiento de las páginas del hotel. Los datos y las reglas están en el servidor (servlets y clases de src/mundo). */

/* Bootstrap 6 se entrega como módulo ES, por eso se importa desde el CDN (no hay variable global "bootstrap"). */
import('https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.1/dist/js/bootstrap.bundle.min.js').then(function (bootstrap) {
  'use strict';

  function dinero(n) {
    return '$ ' + Math.round(n).toLocaleString('es-CO');
  }

  function aviso(texto, tipo) {
    var cont = document.getElementById('avisos');
    if (!cont) { return; }
    var el = document.createElement('div');
    el.className = 'toast theme-' + (tipo || 'success');
    el.setAttribute('role', 'alert');
    el.setAttribute('aria-live', 'assertive');
    el.setAttribute('aria-atomic', 'true');
    el.innerHTML = '<div class="toast-header"><strong class="me-auto">Hotel Cañaveral</strong>' +
      '<button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Cerrar"></button></div>' +
      '<div class="toast-body"></div>';
    el.querySelector('.toast-body').textContent = texto;
    cont.appendChild(el);
    var t = bootstrap.Toast.getOrCreateInstance(el, { delay: 4500 });
    el.addEventListener('hidden.bs.toast', function () { el.remove(); });
    t.show();
  }

  /* Avisos que dejó el servidor para esta página */
  document.querySelectorAll('[data-aviso]').forEach(function (el) {
    aviso(el.textContent, el.dataset.tipo);
    el.remove();
  });

  /* ---------- Clave: mostrar u ocultar ---------- */
  document.querySelectorAll('.caja .ver').forEach(function (boton) {
    var campo = boton.parentElement.querySelector('input');
    var icono = boton.querySelector('i');
    boton.addEventListener('click', function () {
      var oculta = campo.type === 'password';
      campo.type = oculta ? 'text' : 'password';
      icono.className = oculta ? 'bi bi-eye-slash' : 'bi bi-eye';
      boton.setAttribute('aria-label', oculta ? 'Ocultar clave' : 'Mostrar clave');
    });
  });

  /* ---------- Tablas: buscar ---------- */
  document.querySelectorAll('[data-filtro]').forEach(function (input) {
    input.addEventListener('input', function () {
      var tabla = document.querySelector(input.dataset.filtro);
      var q = input.value.toLowerCase();
      tabla.querySelectorAll('tbody tr').forEach(function (tr) {
        tr.hidden = q !== '' && tr.textContent.toLowerCase().indexOf(q) === -1;
      });
    });
  });

  /* ---------- Lista + panel lateral (clientes, habitaciones, reservas...) ---------- */
  var panel = document.getElementById('panelForm');
  if (panel) {
    var form = document.querySelector(panel.dataset.form);
    var oc = bootstrap.Drawer.getOrCreateInstance(panel);
    var titulo = panel.querySelector('.drawer-title');
    var tabla = document.querySelector('table[data-form]');

    function modo(edicion) {
      panel.querySelectorAll('[data-solo-nuevo]').forEach(function (b) { b.hidden = edicion; });
      panel.querySelectorAll('[data-solo-edicion]').forEach(function (b) { b.hidden = !edicion; });
      titulo.textContent = edicion ? panel.dataset.tituloEditar : panel.dataset.tituloNuevo;
    }
    function marcar(fila) {
      tabla.querySelectorAll('tr.table-active').forEach(function (x) { x.classList.remove('table-active'); x.removeAttribute('aria-current'); });
      if (fila) { fila.classList.add('table-active'); fila.setAttribute('aria-current', 'true'); }
    }
    function vaciar() {
      form.reset();
      form.dispatchEvent(new Event('hotel:vaciado'));
    }

    document.querySelectorAll('[data-nuevo]').forEach(function (b) {
      b.addEventListener('click', function () { vaciar(); marcar(null); modo(false); oc.show(); });
    });

    tabla.querySelectorAll('tbody tr[data-fill], tbody tr[data-protegido]').forEach(function (tr) {
      function elegir() {
        if (tr.dataset.protegido === '1') { aviso(tr.dataset.motivo || 'Este registro está protegido.', 'info'); return; }
        vaciar();
        marcar(tr);
        var datos = JSON.parse(tr.dataset.fill);
        Object.keys(datos).forEach(function (campo) {
          var el = form.elements[campo];
          if (el) { el.value = datos[campo]; el.dispatchEvent(new Event('input', { bubbles: true })); el.dispatchEvent(new Event('change', { bubbles: true })); }
        });
        modo(true);
        oc.show();
      }
      tr.addEventListener('click', elegir);
      tr.addEventListener('keydown', function (e) {
        if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); elegir(); }
      });
    });

    panel.addEventListener('shown.bs.drawer', function () {
      var primero = form.querySelector('input:not([readonly]):not([type=hidden]), select');
      if (primero) { primero.focus(); }
    });
    panel.addEventListener('hidden.bs.drawer', function () { marcar(null); });

    form.addEventListener('submit', function (e) {
      if (!form.checkValidity()) {
        e.preventDefault();
        aviso('Revisa los campos marcados en rojo.', 'warning');
        var mal = form.querySelector(':invalid');
        if (mal) { mal.focus(); }
      }
    });
    form.addEventListener('reset', function () { setTimeout(function () { form.dispatchEvent(new Event('hotel:vaciado')); }, 0); });

    var btnEliminar = panel.querySelector('[data-eliminar]');
    var modalEliminar = document.getElementById('modalEliminar');
    if (btnEliminar && modalEliminar) {
      btnEliminar.addEventListener('click', function () {
        panel.addEventListener('hidden.bs.drawer', function abrir() {
          panel.removeEventListener('hidden.bs.drawer', abrir);
          bootstrap.Dialog.getOrCreateInstance(modalEliminar).show();
        });
        oc.hide();
      });
      document.getElementById('confirmarEliminar').addEventListener('click', function () {
        var formEliminar = document.getElementById('formEliminar');
        formEliminar.elements.id.value = form.elements.id.value;
        formEliminar.submit();
      });
    }
  }

  /* ---------- Usuarios: el cliente solo se elige para el tipo "Cliente" ---------- */
  var selRol = document.getElementById('rol');
  var campoCliente = document.getElementById('campoCliente');
  if (selRol && campoCliente) {
    var selCliente = document.getElementById('cliente');
    function mostrarCliente() {
      var esCliente = selRol.value === 'CLIENTE';
      campoCliente.hidden = !esCliente;
      selCliente.required = esCliente;
      if (!esCliente) { selCliente.value = ''; }
    }
    selRol.addEventListener('change', mostrarCliente);
    selRol.form.addEventListener('hotel:vaciado', function () { setTimeout(mostrarCliente, 0); });
    mostrarCliente();
  }

  /* ---------- Check-in: noches y reserva ---------- */
  var ingreso = document.getElementById('ingreso');
  var salida = document.getElementById('salida');
  var noches = document.getElementById('noches');
  function calcularNoches() {
    if (!ingreso || !salida || !noches || !ingreso.value || !salida.value) { noches && (noches.value = ''); return; }
    var a = new Date(ingreso.value.substring(0, 10) + 'T00:00:00');
    var b = new Date(salida.value.substring(0, 10) + 'T00:00:00');
    var n = Math.round((b - a) / 86400000);
    noches.value = n < 1 ? 1 : n;
  }
  if (ingreso && salida) {
    ingreso.addEventListener('input', calcularNoches);
    salida.addEventListener('input', calcularNoches);
    ingreso.form.addEventListener('hotel:vaciado', calcularNoches);
  }
  var reserva = document.getElementById('reserva');
  if (reserva) {
    reserva.addEventListener('change', function () {
      var op = reserva.options[reserva.selectedIndex];
      if (!op.dataset.cliente) { return; }
      document.getElementById('cliente').value = op.dataset.cliente;
      document.getElementById('habitacion').value = op.dataset.habitacion;
      ingreso.value = op.dataset.ingreso;
      salida.value = op.dataset.salida;
      calcularNoches();
    });
  }

  /* ---------- Ventas: resumen, totales y cuenta abierta ---------- */
  var carritoTabla = document.getElementById('carrito');
  if (carritoTabla) {
    var items = [];
    var cuentaCargada = false;
    var selCliente = document.getElementById('cliente');
    var selProducto = document.getElementById('producto');
    var cantidad = document.getElementById('cantidad');
    var banner = document.getElementById('bannerCuenta');
    var tituloVentas = document.getElementById('tituloVentas');
    var btnGuardarVenta = document.getElementById('btnGuardarVenta');
    var formVenta = document.getElementById('formVenta');

    function pintarResumen() {
      var cuerpo = carritoTabla.querySelector('tbody');
      cuerpo.innerHTML = '';
      var exento = 0, iva5 = 0, iva19 = 0, total = 0;
      items.forEach(function (it, i) {
        var base = it.precio * it.cant;
        var i5 = it.iva === 5 ? base * 0.05 : 0;
        var i19 = it.iva === 19 ? base * 0.19 : 0;
        if (it.iva === 0) { exento += base; }
        iva5 += i5; iva19 += i19; total += base + i5 + i19;
        var tr = document.createElement('tr');
        tr.innerHTML = '<td></td><td class="num"></td><td class="num"></td><td></td><td class="num"></td>' +
          '<td class="text-end"><button type="button" class="btn-outline theme-danger btn-sm btn-icon" title="Quitar"><i class="bi bi-x-lg" aria-hidden="true"></i><span class="visually-hidden"></span></button></td>';
        var td = tr.children;
        td[0].textContent = it.nombre;
        td[1].textContent = it.cant;
        td[2].textContent = dinero(it.precio);
        td[3].textContent = it.iva === 0 ? 'Exento' : it.iva + '%';
        td[4].textContent = dinero(base);
        td[5].querySelector('.visually-hidden').textContent = 'Quitar ' + it.nombre;
        td[5].querySelector('button').addEventListener('click', function () { items.splice(i, 1); pintarResumen(); });
        cuerpo.appendChild(tr);
      });
      document.getElementById('vacioResumen').hidden = items.length > 0;
      document.getElementById('tExento').textContent = dinero(exento);
      document.getElementById('tIva5').textContent = dinero(iva5);
      document.getElementById('tIva19').textContent = dinero(iva19);
      document.getElementById('tTotal').textContent = dinero(total);
    }

    function clienteCambio() {
      var op = selCliente.options[selCliente.selectedIndex];
      if (op && op.dataset.cuenta) {
        cuentaCargada = true;
        items = JSON.parse(op.dataset.consumos);
        banner.hidden = false;
        document.getElementById('textoCuenta').textContent = 'Cuenta ' + op.dataset.cuenta + ' abierta · Habitación ' + op.dataset.habitacion;
        tituloVentas.textContent = 'Ventas · Cuenta ' + op.dataset.cuenta + ' abierta · Habitación ' + op.dataset.habitacion;
        tituloVentas.classList.add('fg-primary');
        btnGuardarVenta.innerHTML = '<i class="bi bi-journal-text me-1" aria-hidden="true"></i>Actualizar cuenta';
      } else {
        if (cuentaCargada) { items = []; }
        cuentaCargada = false;
        banner.hidden = true;
        tituloVentas.textContent = 'Ventas';
        tituloVentas.classList.remove('fg-primary');
        btnGuardarVenta.innerHTML = '<i class="bi bi-receipt me-1" aria-hidden="true"></i>Guardar venta';
      }
      pintarResumen();
    }
    selCliente.addEventListener('change', clienteCambio);
    formVenta.addEventListener('reset', function () {
      setTimeout(function () { items = []; cuentaCargada = false; clienteCambio(); }, 0);
    });

    document.getElementById('btnAgregar').addEventListener('click', function () {
      var op = selProducto.options[selProducto.selectedIndex];
      var cant = parseInt(cantidad.value, 10);
      if (!op.value) { aviso('Elige un producto.', 'warning'); selProducto.focus(); return; }
      if (isNaN(cant) || cant <= 0) { cantidad.classList.add('is-invalid'); aviso('La cantidad debe ser un número mayor a 0.', 'warning'); cantidad.focus(); return; }
      var existencia = parseInt(op.dataset.existencia, 10);
      var yaEnResumen = 0;
      items.forEach(function (it) { if (it.nombre === op.dataset.nombre) { yaEnResumen += it.cant; } });
      if (cant + yaEnResumen > existencia) { aviso('No hay existencia suficiente. Quedan ' + (existencia - yaEnResumen) + ' unidades.', 'danger'); return; }
      cantidad.classList.remove('is-invalid');
      var existente = items.filter(function (it) { return it.nombre === op.dataset.nombre; })[0];
      if (existente) { existente.cant += cant; }
      else { items.push({ id: parseInt(op.value, 10), nombre: op.dataset.nombre, cant: cant, precio: parseInt(op.dataset.precio, 10), iva: parseInt(op.dataset.iva, 10) }); }
      cantidad.value = '';
      pintarResumen();
    });

    formVenta.addEventListener('submit', function (e) {
      if (!formVenta.checkValidity()) {
        e.preventDefault();
        aviso('Revisa los campos marcados en rojo.', 'warning');
        return;
      }
      if (!cuentaCargada && items.length === 0) {
        e.preventDefault();
        aviso('Agrega al menos un producto a la venta.', 'warning');
        return;
      }
      formVenta.querySelectorAll('input[name=item]').forEach(function (campo) { campo.remove(); });
      items.forEach(function (it) {
        var campo = document.createElement('input');
        campo.type = 'hidden';
        campo.name = 'item';
        campo.value = it.id + ':' + it.cant;
        formVenta.appendChild(campo);
      });
    });
    clienteCambio();
  }

  /* ---------- Cuentas y checkout ---------- */
  var tablaCuentas = document.getElementById('tablaCuentas');
  if (tablaCuentas) {
    var cuentaActual = null;
    var btnCheckout = document.getElementById('btnCheckout');

    tablaCuentas.querySelectorAll('tbody tr[data-cuenta]').forEach(function (tr) {
      function elegirCuenta() {
        tablaCuentas.querySelectorAll('tr.table-active').forEach(function (x) { x.classList.remove('table-active'); x.removeAttribute('aria-current'); });
        tr.classList.add('table-active');
        tr.setAttribute('aria-current', 'true');
        cuentaActual = tr;
        var cuerpo = document.querySelector('#tablaDetalle tbody');
        cuerpo.innerHTML = '';
        JSON.parse(tr.dataset.lineas).forEach(function (l) {
          var fila = document.createElement('tr');
          fila.innerHTML = '<td></td><td class="num"></td><td class="num"></td><td></td><td class="num"></td>';
          fila.children[0].textContent = l.nombre;
          fila.children[1].textContent = l.cant;
          fila.children[2].textContent = dinero(l.precio);
          fila.children[3].textContent = l.iva === 0 ? 'Exento' : l.iva + '%';
          fila.children[4].textContent = dinero(l.precio * l.cant);
          cuerpo.appendChild(fila);
        });
        document.getElementById('detalleVacio').hidden = true;
        document.getElementById('totalEstimado').textContent = dinero(Number(tr.dataset.total));
        document.getElementById('tituloDetalle').textContent = 'Detalle de la cuenta ' + tr.dataset.cuenta + ' · ' + tr.dataset.cliente;
        btnCheckout.hidden = false;
      }
      tr.addEventListener('click', elegirCuenta);
      tr.addEventListener('keydown', function (e) { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); elegirCuenta(); } });
    });

    btnCheckout.addEventListener('click', function () {
      document.getElementById('checkoutTexto').textContent = '¿Hacer el checkout de la cuenta ' + cuentaActual.dataset.cuenta + '? Se cobra ' +
        dinero(Number(cuentaActual.dataset.total)) + ' y la habitación ' + cuentaActual.dataset.habitacion + ' queda libre.';
      document.getElementById('checkoutId').value = cuentaActual.dataset.cuenta;
      bootstrap.Dialog.getOrCreateInstance(document.getElementById('modalCheckout')).show();
    });

    /* Después del checkout el servidor deja la factura lista para mostrarla */
    var modalFactura = document.getElementById('modalFactura');
    if (modalFactura && modalFactura.dataset.abrir) {
      bootstrap.Dialog.getOrCreateInstance(modalFactura).show();
    }
  }

  /* ---------- Historial de facturas ---------- */
  var tablaFacturas = document.getElementById('tablaFacturas');
  if (tablaFacturas) {
    tablaFacturas.querySelectorAll('tbody tr[data-detalle]').forEach(function (tr) {
      function ver() {
        tablaFacturas.querySelectorAll('tr.table-active').forEach(function (x) { x.classList.remove('table-active'); x.removeAttribute('aria-current'); });
        tr.classList.add('table-active');
        tr.setAttribute('aria-current', 'true');
        document.getElementById('detalleFactura').textContent = tr.dataset.detalle;
      }
      tr.addEventListener('click', ver);
      tr.addEventListener('keydown', function (e) { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); ver(); } });
    });
  }

  /* ---------- Reportes ---------- */
  var selReporte = document.getElementById('selReporte');
  if (selReporte) {
    function mostrarReporte() {
      document.querySelectorAll('.reporte').forEach(function (el) { el.hidden = el.dataset.rep !== selReporte.value; });
    }
    selReporte.addEventListener('change', mostrarReporte);
    document.getElementById('btnActualizar').addEventListener('click', function () { window.location.href = 'reportes?rep=' + selReporte.value; });
    mostrarReporte();
  }
});

/* Un formulario se envía una sola vez: un doble clic o Enter + clic mandaba dos POST y el segundo fallaba por el token CSRF. */
document.addEventListener('submit', function (e) {
  var form = e.target;
  if (e.defaultPrevented) { return; }
  if (form.dataset.enviado) { e.preventDefault(); return; }
  form.dataset.enviado = '1';
  setTimeout(function () { delete form.dataset.enviado; }, 4000);
});

/* Requisitos de la clave en vivo. Es solo ayuda: el servidor (PoliticaClave.java) vuelve a revisar todo. */
(function () {
  var REGLAS = [
    { texto: 'Entre 10 y 128 caracteres', ok: function (c) { return c.length >= 10 && c.length <= 128; } },
    { texto: 'Una mayúscula', ok: function (c) { return /\p{Lu}/u.test(c); } },
    { texto: 'Una minúscula', ok: function (c) { return /\p{Ll}/u.test(c); } },
    { texto: 'Un número', ok: function (c) { return /\d/.test(c); } },
    { texto: 'Un símbolo, por ejemplo # ! ? . -', ok: function (c) { return /[^\p{L}\d]/u.test(c); } },
    { texto: 'Sin espacios al inicio ni al final', ok: function (c) { return c === c.trim(); } },
    { texto: 'No contiene el usuario', ok: function (c, u) { return u.length < 3 || c.toLowerCase().indexOf(u.toLowerCase()) < 0; } }
  ];
  document.querySelectorAll('[data-requisitos]').forEach(function (lista) {
    var form = lista.closest('form');
    var clave = form.querySelector('#clave');
    var usuario = form.querySelector('#usuario');
    var obligatoria = clave.required || form.querySelector('[data-solo-nuevo]') !== null;
    lista.innerHTML = REGLAS.map(function (r) { return '<li><i class="bi bi-circle" aria-hidden="true"></i>' + r.texto + '</li>'; }).join('');
    var items = lista.querySelectorAll('li');
    function pintar() {
      var c = clave.value, u = usuario ? usuario.value : '';
      var todas = true;
      REGLAS.forEach(function (r, i) {
        var bien = c !== '' && r.ok(c, u);
        if (!bien) { todas = false; }
        items[i].classList.toggle('cumple', bien);
        items[i].querySelector('i').className = 'bi ' + (bien ? 'bi-check-circle-fill' : 'bi-circle');
      });
      /* Al editar un usuario la clave puede quedar vacía (no se cambia); si escribe algo, debe cumplir */
      clave.setCustomValidity(c === '' || todas ? '' : 'La clave no cumple los requisitos.');
    }
    clave.addEventListener('input', pintar);
    if (usuario) { usuario.addEventListener('input', pintar); }
    form.addEventListener('reset', function () { setTimeout(pintar, 0); });
    pintar();
  });
})();
