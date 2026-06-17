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
{if ($custom_js != '')}
  <script>
    {$custom_js nofilter}
  </script>
{/if}
{if ($custom_css != '')}
  <style id="productseverywhere_custom_css" type="text/css">
    {$custom_css nofilter}
  </style>
{/if}
{assign var='pe_column' value=''}
{if $productseverywhere_column && ($productseverywhere_column == 'left' || $productseverywhere_column == 'right')}
  {assign var='pe_column' value='productseverywhere_column'}
  {*include file="./productseverywhere15_column.tpl" products=$productseverywhere_products*}
{/if}
<script>
  if (document.addEventListener) {
    window.addEventListener('load', loadProductsEverywhere{$productseverywhere_hook|escape:'html':'UTF-8'}, false);
  } else {
    window.attachEvent('onload', loadProductsEverywhere{$productseverywhere_hook|escape:'html':'UTF-8'});
  }
  function loadProductsEverywhere{$productseverywhere_hook|escape:'html':'UTF-8'}() {
    var productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'} = $(".productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}");
    if (productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'}.width() === 100 || productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'}.width() === 0) {
      productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'} = productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'}.next();
    }
    $(".productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'} .products").css('justify-content','center');
  }
</script>
<script>
  $(document).ready(function() {
    {if version_compare($smarty.const._PS_VERSION_,'1.6.1','<')}
    $('div.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'} ul#product_list').addClass('productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}');
    {/if}
      var ulSelector = $('ul.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}');
      ulSelector.removeClass('list').addClass('grid');
      if (ulSelector.width() === 100 || ulSelector.width() === 0) {
          ulSelector = ulSelector.next();
      }
      if (ulSelector.width() < 500) {
          $('#productseverywhere li.ajax_block_product').css('width', '100%');
      }
      $('ul.productseverywhere-container_{$productseverywhere_hook|escape:"html":"UTF-8"} li.ajax_block_product')
          .removeClass('first-in-line')
          .removeClass('first-item-of-tablet-line')
          .removeClass('first-item-of-mobile-line')
          .removeClass('last-item-of-tablet-line')
          .removeClass('last-item-of-mobile-line')
          .removeClass('last-tablet-line')
          .removeClass('last-mobile-line')
          .removeClass('last-in-line')
          .removeClass('last-line')
      ;
      {if $carousel && $productseverywhere_products|@count > 1}
      var containerWidth = ulSelector.width();
      var numberOfVisibleSlides;
      if (containerWidth < 420) {
          numberOfVisibleSlides = 1;
      } else if (containerWidth < 768) {
          numberOfVisibleSlides = 2;
      } else if (containerWidth < 1200) {
          numberOfVisibleSlides = 3;
      } else {
          numberOfVisibleSlides = {$nb_products_carousel|escape:'html':'UTF-8'};
      }
      if (numberOfVisibleSlides >= {$nb_products_carousel|escape:'html':'UTF-8'}) {
          numberOfVisibleSlides = {$nb_products_carousel|escape:'html':'UTF-8'};
      }
      var li_width = (containerWidth / numberOfVisibleSlides) - 1;
      $('ul.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}').bxSlider({
          auto: {$autoplay_carousel|escape:'html':'UTF-8'},
          infiniteLoop: true,
          slideSelector: 'ul.productseverywhere-container_{$productseverywhere_hook|escape:"html":"UTF-8"} li.ajax_block_product',
          minSlides: 1,
          maxSlides: numberOfVisibleSlides,
          moveSlides: 1,
          useCSS: false,
          //easing: 'easeInBack',
          shrinkItems: false,
          pager: {$show_nav_carousel|escape:'html':'UTF-8'},
          controls: {$show_nav_carousel|escape:'html':'UTF-8'},
          slideWidth: li_width
      });
      $('ul.productseverywhere-container_{$productseverywhere_hook|escape:"html":"UTF-8"} li.ajax_block_product').css('width', li_width + 'px');
      //$('ul.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}').css('transform', 'translate3d(-' + li_width + 'px, 0px, 0px)');
      {/if}
  });
</script>
<div class="{if $group_by_tabs eq true}tabbertab{/if} productseverywhere-container-all productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}{if isset($position_class)} {$position_class|escape:'html':'UTF-8'}{/if}"{if $productseverywhere_hook == 'hookDisplayProductButtons'} style="display: none;" {/if}>
  <div class="block products_block clearfix productseverywhere-section clearfix section-title" style="margin-bottom: 10px;">
    <h3 class="title_block revealOnScroll animated fadeInUp">
        {if $block_title_link != ''}<a href="{$block_title_link|escape:'html':'UTF-8'}" title="{$block_title|escape:'html':'UTF-8'}" rel="nofollow">{/if}
        {$block_title|escape:'html':'UTF-8'}
        {if $block_title_link != ''}</a>{/if}
    </h3>
  </div>
  <div class="productseverywhere_{$productseverywhere_id|escape:'html':'UTF-8'} {$pe_column|escape:'html':'UTF-8'}{if $carousel eq true} productseverywhere-carousel productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}{else} products row{/if}">
    {include file="$tpl_dir./product-list.tpl" products=$productseverywhere_products class="tab-pane productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}{if isset($position_class)} {$position_class|escape:'html':'UTF-8'}{/if}" id='productseverywhere'}
  </div>
</div>
{*include file="$tpl_dir./product-list.tpl" products=$productseverywhere_products*}
<script>
  {literal}
  //https://github.com/jfriend00/docReady
!function(t,n){t=t||"docReady",n=n||window;var e=[],o=!1,d=!1;function a(){if(!o){o=!0;for(var t=0;t<e.length;t++)e[t].fn.call(window,e[t].ctx);e=[]}}function c(){"complete"===document.readyState&&a()}n[t]=function(t,n){if("function"!=typeof t)throw new TypeError("callback for docReady(fn) must be a function");o?setTimeout(function(){t(n)},1):(e.push({fn:t,ctx:n}),"complete"===document.readyState?setTimeout(a,1):d||(document.addEventListener?(document.addEventListener("DOMContentLoaded",a,!1),window.addEventListener("load",a,!1)):(document.attachEvent("onreadystatechange",c),window.attachEvent("onload",a)),d=!0))}}("docReady",window);
  {/literal}
  {if $productseverywhere_product_quickview && ($productseverywhere_action == '' || !$productseverywhere_action)}
    docReady(hideQuickView);
    function hideQuickView() {
      $(".productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}").remove();
    }
  {/if}
  {if ($productseverywhere_action == 'quickview' || $productseverywhere_action === 1)}
    docReady(showQuickView);
    function showQuickView() {
      {if $productseverywhere_product_quickview}
        $(".quickview .productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}").show();
      {else}
        $(".quickview .productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}").hide();
      {/if}
    }
  {/if}
  {if $productseverywhere_product_buttons && $productseverywhere_action != 'quickview' && $productseverywhere_action !== 1}
    docReady(showProductButtons);
    function showProductButtons() {
      $(".productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}").show();
    }
  {/if}
  {if $carousel && $productseverywhere_product_quickview}
    docReady(loadProductsEverywhereCarousel{$productseverywhere_hook|escape:'html':'UTF-8'});
  {/if}
</script>
<script>
    if (document.addEventListener) {
        window.addEventListener('load', loadProductsEverywhere{$productseverywhere_hook|escape:'html':'UTF-8'}, false);
    } else {
        window.attachEvent('onload', loadProductsEverywhere{$productseverywhere_hook|escape:'html':'UTF-8'});
    }
    function loadProductsEverywhere{$productseverywhere_hook|escape:'html':'UTF-8'}() {
        var productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'} = $(".productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}");
        if (productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'}.width() === 100 || productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'}.width() === 0) {
            productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'} = productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'}.next();
        }
        $(".productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'} .products").css('justify-content','center');
    }
</script>
