# Cómo Probar Olympo QR

Este paquete es una librería para FilamentPHP. Para probarlo necesitas instalarlo en un proyecto Laravel con Filament.

## Opción 1: Usar en un Proyecto Laravel Existente con Filament

Si ya tienes un proyecto Laravel con Filament instalado:

### 1. Agrega el repositorio local a tu proyecto Laravel

En tu proyecto Laravel, edita `composer.json` y agrega:

```json
{
    "repositories": [
        {
            "type": "path",
            "url": "../olympo-qr"
        }
    ]
}
```

### 2. Instala el paquete

```bash
composer require olympo/qr
```

### 3. Usa el componente en tu Resource

```php
use Olympo\Qr\Components\Qr;

// En el formulario de tu Resource
public static function form(Form $form): Form
{
    return $form->schema([
        Qr::make('qr_code')
            ->asSlideOver()
            ->optionsColumn('qr_options'),
    ]);
}
```

### 4. Agrega las columnas a tu migración

```php
Schema::create('tu_tabla', function (Blueprint $table) {
    $table->string('qr_code')->nullable();
    $table->text('qr_options')->nullable();
});
```

### 5. Agrega el cast en tu modelo

```php
protected $casts = [
    'qr_options' => 'array',
];
```

---

## Opción 2: Crear un Proyecto de Prueba desde Cero

### 1. Crear nuevo proyecto Laravel

```bash
cd C:\Users\ALIENWARE\Desktop
composer create-project laravel/laravel olympo-qr-test
cd olympo-qr-test
```

### 2. Instalar Filament

```bash
composer require filament/filament:"^3.0"
php artisan filament:install --panels
```

### 3. Configurar la base de datos

Edita `.env` y configura tu base de datos MySQL/SQLite

```env
DB_CONNECTION=sqlite
# DB_HOST=127.0.0.1
# DB_PORT=3306
# DB_DATABASE=olympo_qr_test
# DB_USERNAME=root
# DB_PASSWORD=
```

### 4. Crear la base de datos SQLite (si usas SQLite)

```bash
php artisan migrate
```

### 5. Crear un usuario admin

```bash
php artisan make:filament-user
```

### 6. Agregar el repositorio local de Olympo QR

Edita `composer.json` del proyecto test:

```json
{
    "repositories": [
        {
            "type": "path",
            "url": "../olympo-qr"
        }
    ]
}
```

### 7. Instalar Olympo QR

```bash
composer require olympo/qr
```

### 8. Crear un Resource de ejemplo

```bash
php artisan make:filament-resource Link
```

Edita la migración `database/migrations/xxxx_create_links_table.php`:

```php
Schema::create('links', function (Blueprint $table) {
    $table->id();
    $table->string('name');
    $table->string('qr_code')->nullable();
    $table->text('qr_options')->nullable();
    $table->timestamps();
});
```

Ejecuta la migración:

```bash
php artisan migrate
```

### 9. Edita el modelo `app/Models/Link.php`

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Link extends Model
{
    protected $fillable = ['name', 'qr_code', 'qr_options'];

    protected $casts = [
        'qr_options' => 'array',
    ];
}
```

### 10. Edita el Resource `app/Filament/Resources/LinkResource.php`

```php
use Olympo\Qr\Components\Qr;
use Filament\Forms\Components\TextInput;

public static function form(Form $form): Form
{
    return $form
        ->schema([
            TextInput::make('name')
                ->required(),

            Qr::make('qr_code')
                ->asSlideOver()
                ->optionsColumn('qr_options')
                ->uploadDisk('public')
                ->uploadDirectory('qr-codes'),
        ]);
}

public static function table(Table $table): Table
{
    return $table
        ->columns([
            TextColumn::make('name'),
            TextColumn::make('qr_code')
                ->formatStateUsing(function (string $state, $record) {
                    return \Olympo\Qr\Facades\Qr::render(
                        data: $state,
                        options: $record->qr_options
                    );
                })
                ->html(),
        ]);
}
```

### 11. Ejecutar el proyecto

```bash
php artisan serve
```

Visita: `http://localhost:8000/admin`

---

## Opción 3: Usar el paquete de Workbench (Ya configurado)

Este paquete ya tiene Orchestra Testbench instalado. Puedes ejecutar:

```bash
cd C:\Users\ALIENWARE\Desktop\olympo-qr
composer test
```

---

## Build de Assets (Solo si modificas JavaScript)

Si modificas los archivos JavaScript en `resources/js/`:

```bash
npm install
npm run dev    # Para desarrollo
npm run build  # Para producción
```

---

## ¿Cuál opción usar?

- **Opción 1**: Si ya tienes un proyecto Laravel con Filament
- **Opción 2**: Si quieres crear un proyecto desde cero para probar
- **Opción 3**: Para ejecutar tests unitarios
