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
{if $carousel && $productseverywhere_products|@count > 1}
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
{/if}
{if $productseverywhere_theme == 'theme_ecolife_digital1' || $productseverywhere_theme == 'extreme_sport'}
{assign var=productseverywhere_theme_classes value=''}
{else}
{assign var=productseverywhere_theme_classes value='products-grid'}
{/if}
<script>
  $(window).load(function(){
    {if version_compare($smarty.const._PS_VERSION_,'1.6.1','<')}
    $('div.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'} ul#product_list').addClass('productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}');
    {/if}
      var ulSelector = $('.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}');
      ulSelector.removeClass('list').addClass('grid');
      if (ulSelector.width() === 100 || ulSelector.width() === 0) {
          ulSelector = ulSelector.next();
      }
      if (ulSelector.width() < 500) {
          $('#productseverywhere .ajax_block_product').css('width', '100%');
      }
      $('.productseverywhere-container_{$productseverywhere_hook|escape:"html":"UTF-8"} .ajax_block_product')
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
      var carouselSelector = $('.productseverywhere-carousel .productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}');
      var containerWidth = carouselSelector.outerWidth(true);
      var numberOfVisibleSlides;
      if (containerWidth < 420) {
          numberOfVisibleSlides = 1;
      } else if (containerWidth < 768) {
          numberOfVisibleSlides = 2;
      } else if (containerWidth < 1115) {
          numberOfVisibleSlides = 3;
      } else {
          numberOfVisibleSlides = {$nb_products_carousel|escape:'html':'UTF-8'};
      }
      var li_width = (containerWidth / numberOfVisibleSlides);
      //var products_height = $('div.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}').height() + 65;
      //$('div.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'} .bx-viewport').css('height', products_height + 'px');
      var carouselObject = carouselSelector.bxSlider({
          auto: {$autoplay_carousel|escape:'html':'UTF-8'},
          infiniteLoop: true,
          slideSelector: '.productseverywhere-container_{$productseverywhere_hook|escape:"html":"UTF-8"} .ajax_block_product',
          minSlides: 1,
          maxSlides: numberOfVisibleSlides,
          moveSlides: 1,
          useCSS: false,
          //easing: 'easeInBack',
          autoHover: true,
          shrinkItems: true,
          mouseDrag: true,
          //pager: {$show_nav_carousel|escape:'html':'UTF-8'},
          controls: {$show_nav_carousel|escape:'html':'UTF-8'},
          slideWidth: li_width
      });
      $('.productseverywhere-container_{$productseverywhere_hook|escape:"html":"UTF-8"} .ajax_block_product').css('width', li_width + 'px');
      //$('.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'} .product_list').css('transform', 'translate3d(-' + li_width + 'px, 0px, 0px)');
      {if $productseverywhere_theme == 'codigo10'}
      $('.productseverywhere-carousel .bx-controls-direction .bx-prev').removeClass().addClass('prev').prop('id', 'mancarousel_prev');
      $('.productseverywhere-carousel .bx-controls-direction .bx-next').removeClass().addClass('next').prop('id', 'mancarousel_next');
      {/if}
      {/if}
      if (ulSelector.width() >= 1170) {
	  	  $('.productseverywhere-container_{$productseverywhere_hook|escape:"html":"UTF-8"} .ajax_block_product').addClass('productseverywhere_childs');
      }
      {if $productseverywhere_theme == '01 Oslo'}
      ulSelector.find('li').css('margin', '0px').css('clear', 'none');
      carouselObject.goToSlide(1);
      {/if}
  });
</script>
{if $group_by_tabs eq true}
{literal}
<style type="text/css">
  div.productseverywhere-tabberlive {margin-top: 10px;}
  ul.color_to_pick_list {display: inline-block;}
  .productseverywhere-container-all.tabbertab .productseverywhere-section.section-title > h2,
  .productseverywhere-container-all.tabbertab .productseverywhere-section.section-title > h5,
  .productseverywhere-container-all.tabbertab .productseverywhere-section.section-title .title_block {display: none;}
</style>
{/literal}
{/if}
<div class="productseverywhere-container-all productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}{if isset($position_class)} {$position_class|escape:'html':'UTF-8'}{/if}{if $group_by_tabs eq true} tabbertab{/if} {$productseverywhere_theme|escape:'html':'UTF-8'}"{if $productseverywhere_hook == 'hookDisplayProductButtons'} style="display: none;" {/if}>
  <section class="featured-products productseverywhere-section clearfix section-title block {if $productseverywhere_theme == 'codigo10'}container{/if}">
    {if $productseverywhere_theme == '01 Response'}
    <h2 class="{if $isMobile}h5{else}h2{/if} productscategory_h2 page-product-heading">
      {if $block_title_link != ''}<a href="{$block_title_link|escape:'html':'UTF-8'}" title="{$block_title|escape:'html':'UTF-8'}" rel="nofollow">{/if}
      {$block_title|escape:'html':'UTF-8'}
      {if $block_title_link != ''}</a>{/if}
    </h2>
    {else}
    <h4 class="{if $isMobile}h5{else}h4{/if} products-section-title revealOnScroll animated fadeInUp title_block">
      {if $block_title_link != ''}<a href="{$block_title_link|escape:'html':'UTF-8'}" title="{$block_title|escape:'html':'UTF-8'}" rel="nofollow">{/if}
      {$block_title|escape:'html':'UTF-8'}
      {if $block_title_link != ''}</a>{/if}
    </h4>
    {/if}
    <div id="listing_view" class="view_grid productseverywhere_{$productseverywhere_id|escape:'html':'UTF-8'} {if $carousel eq true} productseverywhere-carousel productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}{else} products row{/if}">
      {include file="$tpl_dir./product-list.tpl" products=$productseverywhere_products class="productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}{if isset($position_class)} {$position_class|escape:'html':'UTF-8'}{/if}" id="productseverywhere_{$productseverywhere_hook|escape:'html':'UTF-8'}"}
    </div>
  </section>
</div>
