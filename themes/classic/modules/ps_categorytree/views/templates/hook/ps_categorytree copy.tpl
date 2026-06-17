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

{function name="categories" nodes=[] depth=0}
  {strip}
    {if $nodes|count}
      <ul class="category-sub-menu wl-category-sub-menu">
        {foreach from=$nodes item=node}
          <li data-depth="{$depth}">
{if file_exists($smarty.const._PS_CAT_IMG_DIR_|cat:$node.id|cat:'-0_thumb.jpg')}
  <span{if $node.children} data-toggle="collapse" data-target="#exCollapsingNavbar{$node.id}" class="" style="cursor:pointer"{/if}>
    <img src="{$urls.img_cat_url}{$node.id}-0_thumb.jpg" class="category-sub-menu__icon" alt="{$node.name|escape:'html':'UTF-8'}" width="21" height="21" loading="lazy">
    {$node.name}
  </span>
  {if $node.children}
    <div class="navbar-toggler collapse-icons" data-toggle="collapse" data-target="#exCollapsingNavbar{$node.id}">
    </div>
    <div class="{if $node@first}collapse in{else}collapse{/if}" id="exCollapsingNavbar{$node.id}">
      {categories nodes=$node.children depth=$depth+1}
    </div>
  {/if}
{else}
  <a class="category-sub-link{if $node.in_path} active{/if}" href="{$node.link}"{if $node.children} data-toggle="collapse" data-target="#exCollapsingNavbar{$node.id}" style="cursor:pointer"{/if}>
    {$node.name}
  </a>
  {if $node.children}
    <span class="arrows" data-toggle="collapse" data-target="#exCollapsingNavbar{$node.id}">
      <i class="material-icons arrow-right">&#xE315;</i>
      <i class="material-icons arrow-down">&#xE313;</i>
    </span>
    <div class="collapse" id="exCollapsingNavbar{$node.id}">
      {categories nodes=$node.children depth=$depth+1}
    </div>
  {/if}
{/if}
          </li>
        {/foreach}
      </ul>
    {/if}
  {/strip}
{/function}

<div class="block-categories">
  <ul class="category-top-menu wl-category-top-menu">
    <li class="wl-category-top-menu__top">
    <div class="wl-category-top-menu__top-headline wl-category-headline">
          <img src="{$urls.theme_assets|escape:'html':'UTF-8'}css/category-icons.svg" alt="icon"  />
    {$categories.name}</div></li>
    {if !empty($categories.children)}
      <li class="wl-category-top-menu__item">
      {categories nodes=$categories.children}
      </li>
    {/if}
  </ul>
</div>
