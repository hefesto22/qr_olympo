# Olympo QR

<h4 align="center">QR Code generator with designing options for FilamentPHP</h4>

<p align="center">
<a href="#features">Features</a> •
<a href="#installation">Installation</a> •
<a href="#usage">Usage</a> •
<a href="#examples">Examples</a>
</p>

---

## Features

- 🔥 Set the destination URL
- 🔥 All options in modal or slideOver
- 🔥 Configure all options
- 🔥 Available Options:
  - QR size
  - QR margin
  - QR solid front color
  - QR solid background color
  - QR style: square, round, dot
  - Gradient Color (from, to)
  - Gradient type (vertical, horizontal, diagonal, inverse_diagonal, radial)
  - Eye Color (inner, outer)
  - Eye style (square, circle)
  - Logo/Image upload
  - Download as PNG or SVG

---

## Requirements

- PHP 8.1 or higher
- Laravel 10.x or higher
- FilamentPHP 3.x

---

## Installation

### Step 1: Install via Composer

**Option A: Install from GitHub (Recommended)**

Add the repository to your `composer.json`:

```json
{
    "repositories": [
        {
            "type": "vcs",
            "url": "https://github.com/olympo/qr"
        }
    ]
}
```

Then install the package:

```bash
composer require olympo/qr
```

**Option B: Install from Packagist** *(When published)*

```bash
composer require olympo/qr
```

### Step 2: Publish Translations (Optional)

```bash
php artisan vendor:publish --tag=olympo-qr-translations
```

---

## Usage

### 1. Add Database Columns

Add the required columns to your migration:

```php
Schema::table('your_table', function (Blueprint $table) {
    $table->string('qr_code')->nullable();
    $table->text('qr_options')->nullable();
});
```

Run the migration:

```bash
php artisan migrate
```

### 2. Update Your Model

Add the cast to your model:

```php
use Illuminate\Database\Eloquent\Model;

class YourModel extends Model
{
    protected $fillable = ['qr_code', 'qr_options'];

    protected $casts = [
        'qr_options' => 'array',
    ];
}
```

### 3. Use in Filament Resource

```php
use Olympo\Qr\Components\Qr;
use Filament\Forms\Form;

public static function form(Form $form): Form
{
    return $form->schema([
        Qr::make('qr_code')
            ->label('QR Code')
            ->asSlideOver() // Optional: open in slide over instead of modal
            ->optionsColumn('qr_options') // Column to store QR design options
            ->uploadDisk('public') // Disk for logo uploads
            ->uploadDirectory('qr-codes') // Directory for logo uploads
            ->fileName('qr-code'), // Custom filename for downloads
    ]);
}
```

---

## Examples

### Display QR Code in Table

```php
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;

public static function table(Table $table): Table
{
    return $table->columns([
        TextColumn::make('qr_code')
            ->label('QR Code')
            ->formatStateUsing(function ($state, $record) {
                if (!$state) return '-';

                return \Olympo\Qr\Facades\Qr::render(
                    data: $state,
                    options: $record->qr_options,
                    downloadable: false
                );
            })
            ->html(),
    ]);
}
```

### Display QR Code in Infolist

```php
use Filament\Infolists\Components\TextEntry;
use Filament\Infolists\Infolist;

public static function infolist(Infolist $infolist): Infolist
{
    return $infolist->schema([
        TextEntry::make('qr_code')
            ->label('QR Code')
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

### Use QR Code in Custom Action

```php
use Filament\Actions\Action;

Action::make('generate-qr')
    ->label('Generate QR Code')
    ->fillForm(fn($record) => [
        'qr_options' => \Olympo\Qr\Facades\Qr::getDefaultOptions(),
        'qr_data' => $record->url ?? 'https://',
    ])
    ->form(\Olympo\Qr\Facades\Qr::getFormSchema('qr_data', 'qr_options'))
    ->action(function ($data, $record) {
        $record->update([
            'qr_code' => $data['qr_data'],
            'qr_options' => $data['qr_options'],
        ]);
    })
```

### Render QR Code Anywhere

```php
use Olympo\Qr\Facades\Qr;

// Simple usage
{!! Qr::render(data: 'https://example.com') !!}

// With custom options
{!! Qr::render(
    data: 'https://example.com',
    options: [
        'size' => 400,
        'color' => 'rgba(0, 0, 0, 1)',
        'back_color' => 'rgba(255, 255, 255, 1)',
        'style' => 'round',
    ],
    downloadable: true
) !!}
```

---

## Configuration

### Available Methods

| Method | Description | Default |
|--------|-------------|---------|
| `asSlideOver()` | Open designer in slide over instead of modal | `false` |
| `optionsColumn(string)` | Column name to store QR options | `'options'` |
| `uploadDisk(string)` | Disk for logo uploads | `'public'` |
| `uploadDirectory(string)` | Directory for logo uploads | `null` |
| `fileName(string)` | Custom filename for downloads | `'download'` |
| `actionIcon(string)` | Icon for the QR action button | `'heroicon-o-qr-code'` |

### Default QR Options

```php
[
    'size' => '300',
    'type' => 'png',
    'margin' => '1',
    'color' => 'rgba(74, 74, 74, 1)',
    'back_color' => 'rgba(252, 252, 252, 1)',
    'style' => 'square',
    'hasGradient' => false,
    'gradient_form' => 'rgb(69, 179, 157)',
    'gradient_to' => 'rgb(241, 148, 138)',
    'gradient_type' => 'vertical',
    'hasEyeColor' => false,
    'eye_color_inner' => 'rgb(241, 148, 138)',
    'eye_color_outer' => 'rgb(69, 179, 157)',
    'eye_style' => 'square',
    'correction' => 'H',
    'percentage' => '.2',
]
```

## Changelog

Please see [CHANGELOG](CHANGELOG.md) for more information on recent changes.

## Support

Open an issue on [GitHub](https://github.com/olympo/qr/issues)

## Security

If you find any security-related issues, please open an issue on GitHub.

## License

The MIT License (MIT). Please have a look at [License File](LICENSE.md) for more information.
