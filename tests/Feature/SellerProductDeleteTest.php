<?php

namespace Tests\Feature;

use App\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Laravel\Passport\Passport;
use Tests\TestCase;

class SellerProductDeleteTest extends TestCase
{
    use RefreshDatabase;

    private $categoryId;

    protected function setUp(): void
    {
        parent::setUp();

        if (! file_exists(storage_path('oauth-public.key'))) {
            Artisan::call('passport:keys');
        }

        $this->categoryId = DB::table('categories')->insertGetId([
            'categorie_title' => 'Electronics',
            'categorie_url' => 'electronics',
            'categorie_type' => 'general',
            'categorie_picture' => 'electronics.png',
            'categorie_description' => 'Electronics',
        ]);
    }

    private function createSeller(string $email): array
    {
        $user = new User();
        $user->email = $email;
        $user->password = bcrypt('secret');
        $user->save();

        $sellerId = DB::table('sellers')->insertGetId(['user_id' => $user->id]);

        return [$user, $sellerId];
    }

    private function createProduct(int $sellerId, int $imageCount = 0): int
    {
        $productId = DB::table('products')->insertGetId([
            'seller_id' => $sellerId,
            'categorie_id' => $this->categoryId,
            'product_title' => 'Phone',
            'product_description' => 'A phone',
            'product_price' => 100,
        ]);

        for ($i = 0; $i < $imageCount; $i++) {
            DB::table('product_images')->insert([
                'product_id' => $productId,
                'img_src' => "image-$i.jpg",
            ]);
        }

        return $productId;
    }

    public function test_seller_can_delete_own_product()
    {
        [$user, $sellerId] = $this->createSeller('seller@example.com');
        $productId = $this->createProduct($sellerId);
        Passport::actingAs($user);

        $this->deleteJson("/api/seller-products/$productId")
            ->assertOk()
            ->assertExactJson(['Deleted']);

        $this->assertDatabaseMissing('products', ['id' => $productId]);
    }

    public function test_deleting_product_also_deletes_its_images()
    {
        [$user, $sellerId] = $this->createSeller('seller@example.com');
        $productId = $this->createProduct($sellerId, 2);
        Passport::actingAs($user);

        $this->deleteJson("/api/seller-products/$productId")
            ->assertOk()
            ->assertExactJson(['Deleted']);

        $this->assertDatabaseMissing('products', ['id' => $productId]);
        $this->assertDatabaseMissing('product_images', ['product_id' => $productId]);
    }

    public function test_seller_cannot_delete_another_sellers_product()
    {
        [$owner, $ownerSellerId] = $this->createSeller('owner@example.com');
        [$other] = $this->createSeller('other@example.com');
        $productId = $this->createProduct($ownerSellerId, 1);
        Passport::actingAs($other);

        $this->deleteJson("/api/seller-products/$productId")
            ->assertExactJson(['product not found']);

        $this->assertDatabaseHas('products', ['id' => $productId]);
        $this->assertDatabaseHas('product_images', ['product_id' => $productId]);
    }

    public function test_delete_requires_authentication()
    {
        [, $sellerId] = $this->createSeller('seller@example.com');
        $productId = $this->createProduct($sellerId);

        $this->deleteJson("/api/seller-products/$productId")->assertUnauthorized();

        $this->assertDatabaseHas('products', ['id' => $productId]);
    }

    public function test_legacy_post_delete_product_url_is_not_a_route()
    {
        [$user, $sellerId] = $this->createSeller('seller@example.com');
        $productId = $this->createProduct($sellerId);
        Passport::actingAs($user);

        $this->postJson("/api/seller-products/delete-product/$productId")->assertNotFound();

        $this->assertDatabaseHas('products', ['id' => $productId]);
    }
}
