{*
/**
 * Copyright ETS Software Technology Co., Ltd
 *
 * NOTICE OF LICENSE
 *
 * This file is not open source! Each license that you purchased is only available for 1 website only.
 * If you want to use this file on more websites (or projects), you need to purchase additional licenses.
 * You are not allowed to redistribute, resell, lease, license, sub-license or offer our resources to any third party.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future.
 *
 * @author ETS Software Technology Co., Ltd
 * @copyright  ETS Software Technology Co., Ltd
 * @license    Valid for 1 website (or project) for each purchase of license
 */
*}
{if isset($categories) && $categories}
    {if isset($urls.base_url)}
        {assign var='ets_mm_base_url' value=$urls.base_url}
    {else}
        {assign var='ets_mm_base_url' value=$link->getBaseLink()}
    {/if}
    <ul class="ets_mm_categories">
        {foreach from=$categories item='category'}
            <li {if isset($category.sub) && $category.sub}class="has-sub"{/if}>
                <a class="ets_mm_url" href="{$link->getCategoryLink($category.id_category|intval)}">
                {if file_exists($smarty.const._PS_IMG_DIR_|cat:'c/'|cat:$category.id_category|cat:'-0_thumb.jpg')}
                    <img class="mm-cat-ico"
                         src="{$ets_mm_base_url}img/c/{$category.id_category}-0_thumb.jpg"
                         alt="{$category.name|escape:'html':'UTF-8'}">
                {/if}
                {$category.name|escape:'html':'UTF-8'}</a>
                {if isset($category.sub) && $category.sub}
                    <span class="arrow closed"></span>
                    {$category.sub nofilter}
                {/if}
            </li>
        {/foreach}
    </ul>
{/if}
