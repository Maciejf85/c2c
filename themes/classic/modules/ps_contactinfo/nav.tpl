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
<div id="_desktop_contact_link">
  <div id="contact-link" >
  {if $contact_infos.phone}
<a href="tel:{$contact_infos.phone|replace:' ':''|escape:'htmlall':'UTF-8'}" class="wl-contact-link">
  <img src="{$urls.theme_assets}css/i-phone.svg" 
       alt="Phone" 
       class="wl-phone-icon" />
  {l s='Zadzwoń teraz:' d='Shop.Theme.Global'} 
  {$contact_infos.phone|escape:'html':'UTF-8'}
</a>
    {else}
      <a href="{$urls.pages.contact}">{l s='Contact us' d='Shop.Theme.Global'}</a>
    {/if}
  </div>
  <div class="top-banner-info">
  <div class="top-banner-info__open">
    {l s='8:00 - 16:00 (pn-pt)' d='Shop.Theme.Global'}
  </div>

  <div class="top-banner-info__email">
    <a href="mailto:{Configuration::get('PS_SHOP_EMAIL')|escape:'html':'UTF-8'}">
      {l s='email:' d='Shop.Theme.Global'} {Configuration::get('PS_SHOP_EMAIL')|escape:'html':'UTF-8'}
    </a>
  </div>
</div>
</div>

