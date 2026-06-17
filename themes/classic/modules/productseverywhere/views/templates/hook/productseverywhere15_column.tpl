{**
* Products carousel and slider
*
* ISC License
*
* Copyright (c) 2023 idnovate.com
* idnovate is a Registered Trademark & Property of idnovate.com, innovación y desarrollo SCP
*
* Permission to use, copy, modify, and/or distribute this software for any
* purpose with or without fee is hereby granted, provided that the above
* copyright notice and this permission notice appear in all copies.
*
* THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES WITH
* REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY
* AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY SPECIAL, DIRECT,
* INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM
* LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR
* OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR
* PERFORMANCE OF THIS SOFTWARE.
*
* @author    idnovate
* @copyright 2024 idnovate
* @license   https://www.isc.org/licenses/ https://opensource.org/licenses/ISC ISC License
*}
<style type="text/css">
	.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'} {literal}{width: auto!important;}{/literal}
</style>
<div id="special_block_right" class="block products_block exclusive blockspecials">
	<h4 class="title_block">{$block_title|escape:'html':'UTF-8'}</h4>
	<div class="block_content">
		<ul class="products clearfix productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}">
			{foreach from=$products item='product' name='product'}
			{if $carousel}
			<li class="product_image" style="clear: both;">
				<a href="{$product.link|escape:'html':'UTF-8'}"><img src="{$link->getImageLink($product.link_rewrite, $product.id_image, 'medium_default')|escape:'html'}" alt="{$product.legend|escape:html:'UTF-8'}" height="{$mediumSize.height|escape:'html':'UTF-8'}" width="{$mediumSize.width|escape:'html':'UTF-8'}" title="{$product.name|escape:html:'UTF-8'}" style="float: left;" /></a>
				{if !$PS_CATALOG_MODE}
					{if $product.specific_prices}
						{assign var='specific_prices' value=$product.specific_prices}
						{if $specific_prices.reduction_type == 'percentage' && ($specific_prices.from == $specific_prices.to OR ($smarty.now|date_format:'%Y-%m-%d %H:%M:%S' <= $specific_prices.to && $smarty.now|date_format:'%Y-%m-%d %H:%M:%S' >= $specific_prices.from))}
							<span class="reduction"><span>-{$specific_prices.reduction*100|floatval|escape:'html':'UTF-8'}%</span></span>
						{/if}
					{/if}
				{/if}
					<h5 class="s_title_block"><a href="{$product.link|escape:'html':'UTF-8'}" title="{$product.name|escape:html:'UTF-8'}">{$product.name|escape:html:'UTF-8'}</a></h5>
				{if !$PS_CATALOG_MODE}
					<span class="price-discount">{if !$priceDisplay}{displayWtPrice p=$product.price_without_reduction}{else}{displayWtPrice p=$priceWithoutReduction_tax_excl}{/if}</span>
					<span class="price">{if !$priceDisplay}{displayWtPrice p=$product.price}{else}{displayWtPrice p=$product.price_tax_exc}{/if}</span>
				{/if}
			</li>
			{else}
			<li class="product_image" style="clear: both;">
				<a href="{$product.link|escape:'html':'UTF-8'}"><img src="{$link->getImageLink($product.link_rewrite, $product.id_image, 'medium_default')|escape:'html'}" alt="{$product.legend|escape:html:'UTF-8'}" height="{$mediumSize.height|escape:'html':'UTF-8'}" width="{$mediumSize.width|escape:'html':'UTF-8'}" title="{$product.name|escape:html:'UTF-8'}" /></a>
			</li>
			<li>
				{if !$PS_CATALOG_MODE}
					{if $product.specific_prices}
						{assign var='specific_prices' value=$product.specific_prices}
						{if $specific_prices.reduction_type == 'percentage' && ($specific_prices.from == $specific_prices.to OR ($smarty.now|date_format:'%Y-%m-%d %H:%M:%S' <= $specific_prices.to && $smarty.now|date_format:'%Y-%m-%d %H:%M:%S' >= $specific_prices.from))}
							<span class="reduction"><span>-{$specific_prices.reduction*100|floatval|escape:'html':'UTF-8'}%</span></span>
						{/if}
					{/if}
				{/if}
					<h5 class="s_title_block"><a href="{$product.link|escape:'html':'UTF-8'}" title="{$product.name|escape:html:'UTF-8'}">{$product.name|escape:html:'UTF-8'}</a></h5>
				{if !$PS_CATALOG_MODE}
					<span class="price-discount">
						{if $product.specific_prices}
						{assign var='specific_prices' value=$product.specific_prices}
						{if $specific_prices.reduction_type == 'percentage' && ($specific_prices.from == $specific_prices.to OR ($smarty.now|date_format:'%Y-%m-%d %H:%M:%S' <= $specific_prices.to && $smarty.now|date_format:'%Y-%m-%d %H:%M:%S' >= $specific_prices.from))}
							{displayWtPrice p=$product.price_without_reduction}
						{/if}
						{/if}
					</span>
					<span class="price">{if !$priceDisplay}{displayWtPrice p=$product.price}{else}{displayWtPrice p=$product.price_tax_exc}{/if}</span>
				{/if}
			</li>
			{/if}
			{/foreach}
		</ul>
	</div>
</div>
{if $carousel}
<script>
  $(document).ready(function() {
      var ulSelector = $('ul.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}');
      var containerWidth = ulSelector.width();
      var li_width = containerWidth;
      $('ul.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}').bxSliderPe({
          auto: {$autoplay_carousel|escape:'html':'UTF-8'},
          infiniteLoop: true,
          slideSelector: 'ul.productseverywhere-container_{$productseverywhere_hook|escape:"html":"UTF-8"} li.product_image',
          minSlides: 1,
          maxSlides: 1,
          moveSlides: 1,
          useCSS: false,
          easing: 'easeInBack',
          shrinkItems: true,
          pager: {$show_nav_carousel|escape:'html':'UTF-8'},
          slideWidth: li_width
      });
      $('ul.productseverywhere-container_{$productseverywhere_hook|escape:"html":"UTF-8"} li.product_image').css('width', li_width + 'px');
      //$('ul.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}').css('transform', 'translate3d(-' + li_width + 'px, 0px, 0px)');
  });
</script>
{/if}
