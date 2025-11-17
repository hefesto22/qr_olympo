# 🚀 Quick Start Guide - Olympo QR

This guide will help you get started with Olympo QR in your FilamentPHP project in just 5 minutes.

---

## Prerequisites

Make sure you have:
- ✅ Laravel 10.x or higher installed
- ✅ FilamentPHP 3.x installed and configured
- ✅ A working database connection

---

## Step-by-Step Installation

### 1️⃣ Add GitHub Repository to Composer

Open your Laravel project's `composer.json` file and add the repository:

```json
{
    "name": "your-vendor/your-project",
    "require": {
        "php": "^8.1",
        "laravel/framework": "^10.0"
    },
    "repositories": [
        {
            "type": "vcs",
            "url": "https://github.com/olympo/qr"
        }
    ]
}
```

### 2️⃣ Install the Package

Run in your terminal:

```bash
composer require olympo/qr
```

### 3️⃣ Create a Migration

Create a new migration or modify an existing one:

```bash
php artisan make:migration add_qr_to_your_table
```

Edit the migration file:

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('your_table', function (Blueprint $table) {
            $table->string('qr_code')->nullable()->after('id');
            $table->text('qr_options')->nullable()->after('qr_code');
        });
    }

    public function down(): void
    {
        Schema::table('your_table', function (Blueprint $table) {
            $table->dropColumn(['qr_code', 'qr_options']);
        });
    }
};
```

Run the migration:

```bash
php artisan migrate
```

### 4️⃣ Update Your Model

Add the `qr_options` cast to your model:

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class YourModel extends Model
{
    protected $fillable = [
        'name',
        'qr_code',
        'qr_options',
        // ... other fields
    ];

    protected $casts = [
        'qr_options' => 'array',
    ];
}
```

### 5️⃣ Add to Filament Resource

Edit your Filament Resource (e.g., `app/Filament/Resources/YourResource.php`):

```php
<?php

namespace App\Filament\Resources;

use App\Filament\Resources\YourResource\Pages;
use App\Models\YourModel;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Olympo\Qr\Components\Qr;

class YourResource extends Resource
{
    protected static ?string $model = YourModel::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';

    public static function form(Form $form): Form
    {
        return $form->schema([
            Forms\Components\TextInput::make('name')
                ->required(),

            // Add the QR Code component
            Qr::make('qr_code')
                ->label('QR Code URL')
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
                Tables\Columns\TextColumn::make('name')
                    ->searchable(),

                // Display the QR Code in table
                Tables\Columns\TextColumn::make('qr_code')
                    ->label('QR Code')
                    ->formatStateUsing(function ($state, $record) {
                        if (!$state) return '-';

                        return \Olympo\Qr\Facades\Qr::render(
                            data: $state,
                            options: $record->qr_options,
                            downloadable: false
                        );
                    })
                    ->html()
                    ->searchable(),
            ])
            ->filters([
                //
            ])
            ->actions([
                Tables\Actions\EditAction::make(),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionCollection::make([
                    Tables\Actions\DeleteBulkAction::make(),
                ]),
            ]);
    }

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListYours::route('/'),
            'create' => Pages\CreateYour::route('/create'),
            'edit' => Pages\EditYour::route('/{record}/edit'),
        ];
    }
}
```

---

## 🎉 Done! You're Ready to Use It

Now when you:
1. **Create or Edit** a record in your Filament panel
2. Click on the **QR Code** field
3. A modal/slide-over will open with all customization options
4. Design your QR code with colors, gradients, styles, logos, etc.
5. Save and the QR code will be displayed in your table!

---

## 🎨 Customization Options

When you click the QR field, you can customize:

- **URL/Data**: What the QR code contains
- **Size**: Width and height in pixels
- **Colors**: Foreground and background colors (with transparency)
- **Style**: Square, round, or dot patterns
- **Gradient**: Add beautiful color gradients
- **Eye Customization**: Customize the three corner squares
- **Logo**: Upload your brand logo in the center
- **Download**: Export as PNG or SVG

---

## 📚 Need More Help?

- **Full Documentation**: See [README.md](README.md)
- **Examples**: Check [docs/getting-started/installation.md](docs/getting-started/installation.md)
- **Issues**: Report on [GitHub Issues](https://github.com/olympo/qr/issues)

---

## 💡 Quick Tips

1. **Use in Forms**: The component works in any Filament form (Resources, Pages, Actions, etc.)
2. **Display Anywhere**: Use `Qr::render()` to display QR codes in tables, infolists, or custom views
3. **Downloadable**: Users can download QR codes as PNG or SVG directly from the preview
4. **Responsive**: Works perfectly on mobile and desktop
5. **Accessible**: Full keyboard navigation and screen reader support

---

Enjoy generating beautiful QR codes with Olympo QR! 🚀
