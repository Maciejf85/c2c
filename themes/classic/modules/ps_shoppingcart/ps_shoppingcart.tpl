{**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.md.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to https://devdocs.prestashop.com/ for more information.
 *
 * @author    PrestaShop SA and Contributors <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 *}
<div id="_desktop_cart">
  <div class="blockcart cart-preview {if $cart.products_count > 0}active{else}inactive{/if}"
       data-refresh-url="{$refresh_url|escape:'html':'UTF-8'}">
    <div class="header">
      <a rel="nofollow"
         href="{$cart_url|escape:'html':'UTF-8'}"
         aria-label="{if $cart.products_count > 0}
           {l s='Shopping cart link containing %nbProducts% product(s)' sprintf=['%nbProducts%' => $cart.products_count] d='Shop.Theme.Checkout'}
         {else}
           {l s='Shopping cart link' d='Shop.Theme.Checkout'}
         {/if}">
        <div class="wl-cart-products__wrapper">
          <img src="{$urls.theme_assets|escape:'html':'UTF-8'}css/i-koszyk.svg" alt="Cart" class="wl-cart-icon" />
          <span class="cart-products-count">{$cart.products_count|intval}</span>
        </div>
        <span class="hidden-sm-down">{l s='Cart' d='Shop.Theme.Checkout'}</span>
      </a>
    </div>
  </div>
</div>
