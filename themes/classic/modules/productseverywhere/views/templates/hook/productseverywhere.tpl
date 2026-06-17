{**
* Products carousel and slider
*
* ISC License
*
* Copyright (c) 2025 idnovate.com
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
* @copyright 2025 idnovate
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
  {if $productseverywhere_theme == 'adasrebro'}
  {literal}
  <style>
      .productseverywhere-section .slick-dots {bottom: -25px!important;}
  </style>
  {/literal}
  {/if}
  {if $productseverywhere_theme == 'Monaco'}
  {literal}
  <style>
      .productseverywhere-section .productseverywhere-carousel .product-miniature.col-lg-3 {max-width: 100% !important;}
  </style>
  {/literal}
  {/if}
  {if $carousel && version_compare($smarty.const._PS_VERSION_,'1.7','>=') && $productseverywhere_products|@count > 1}
    <script>
      if (document.addEventListener) {
        window.addEventListener('load', loadProductsEverywhereCarousel{$productseverywhere_hook|escape:'html':'UTF-8'}, false);
      } else {
        window.attachEvent('onload', loadProductsEverywhereCarousel{$productseverywhere_hook|escape:'html':'UTF-8'});
      }
      function loadProductsEverywhereCarousel{$productseverywhere_hook|escape:'html':'UTF-8'}() {
          /*
          var containerWidth = $('.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}').width();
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
          $('.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}').bxSlider({
              auto: {$autoplay_carousel|escape:'html':'UTF-8'},
              infiniteLoop: true,
              slideSelector: 'div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} article.product-miniature',
              minSlides: 1,
              maxSlides: numberOfVisibleSlides,
              moveSlides: 1,
              pager: {$show_nav_carousel|escape:'html':'UTF-8'},
              slideWidth: containerWidth / numberOfVisibleSlides
          });
          */
          var productseverywhere_container = $('.productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}');
          {if $productseverywhere_theme == 'leo_frido'}
          productseverywhere_container = $('.productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'} div.plist_deal div.row');
          {/if}
          {if $productseverywhere_theme == 'classic_theme5'}
          productseverywhere_container = $('.productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'} div#box-product-grid div.row');
          {/if}
          var containerWidth = productseverywhere_container.width();
          var articleWidth = $('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} article.product-miniature').outerWidth(true);
          var numberOfVisibleSlides;
          if (containerWidth < 420) {
              numberOfVisibleSlides = 2;
              articleWidth = $('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} article.product-miniature').width();
          } else if (containerWidth < 768) {
              numberOfVisibleSlides = 3;
              articleWidth = $('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} article.product-miniature').width();
          } else if (containerWidth < 1200) {
              numberOfVisibleSlides = 4;
          } else {
              numberOfVisibleSlides = {$nb_products_carousel|escape:'html':'UTF-8'};
          }
          var numberOfProducts = {$nb_products|escape:'html':'UTF-8'};
          var numberOfProductsFromQuery = {$productseverywhere_products|@count|escape:'html':'UTF-8'};
          var respondTo = 'window';
          if (containerWidth <= 992) {
              respondTo = 'slider';
          }
          {if $productseverywhere_theme == 'laber_complex_home7'}
          var productseverywhere_owl = $('.productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'} .LabProductFilter .LabProductFilterPe');
          productseverywhere_owl.owlCarousel({
              loop : true,
              items : {$nb_products_carousel|escape:'html':'UTF-8'},
              itemsDesktop : [1199,4],
              itemsDesktopSmall : [991,3],
              itemsTablet: [767,2],
              itemsMobile : [480,2],
              slideSpeed : 2000,
              pagination : false,
              paginationSpeed : 2000,
              rewindSpeed : 2000,
              autoplay :  {$autoplay_carousel|escape:'html':'UTF-8'}, 
              stopOnHover: false,
              nav : {$show_nav_carousel|escape:'html':'UTF-8'},
              navText : ['<i class="fa fa-angle-left"></i>', '<i class="fa fa-angle-right"></i>'],
              addClassActive : true,
          });
          /*$(".next-Lab-Specials-prod").click(function(){
          productseverywhere_owl.trigger('owl.next');
          });
          $(".prev-Lab-Specials-prod").click(function(){
          productseverywhere_owl.trigger('owl.prev');
          });*/
          {elseif $productseverywhere_theme == 'multi_sport'}
          var productseverywhere_owl = $('.multi_sport .productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'} #feature-carousel.product_list');
          productseverywhere_owl.owlCarousel({
              items : {$nb_products_carousel|escape:'html':'UTF-8'},
              slideSpeed : 2000,
              pagination : false,
              paginationSpeed : 2000,
              rewindSpeed : 2000,
              autoplay : {$autoplay_carousel|escape:'html':'UTF-8'},
              nav : {$show_nav_carousel|escape:'html':'UTF-8'},
              stopOnHover : true,
              scrollPerPage : true,
              itemsDesktop : [1199,{$nb_products_carousel|escape:'html':'UTF-8'}],
              itemsDesktopSmall : [991,3],
              itemsTablet : [769,2],
              itemsMobile : [479,1],
              addClassActive : true
          });
          {if $show_nav_carousel == 'true'}
          $(".productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'} .sliderfeature_next").click(function(){
              productseverywhere_owl.trigger('owl.next');
          })
          $(".productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'} .sliderfeature_prev").click(function(){
              productseverywhere_owl.trigger('owl.prev');
          });
          {/if}
          {elseif $productseverywhere_theme == 'grainfoodmarket' || $productseverywhere_theme == 'grainfoodmarket_child'}
          var productseverywhere_owl = $('[class*="grainfoodmarket"] .productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}');
          containerWidth = productseverywhere_owl.width();
          articleWidth = 255;
          productseverywhere_owl.owlCarouselAnBS({
              items : {$nb_products_carousel|escape:'html':'UTF-8'},
              slideSpeed : 2000,
              pagination : false,
              paginationSpeed : 2000,
              rewindSpeed : 2000,
              autoplay : {$autoplay_carousel|escape:'html':'UTF-8'},
              autoplayHoverPause : true,
              scrollPerPage : true,
              centerMode: false,
              itemsDesktop : [1199,{$nb_products_carousel|escape:'html':'UTF-8'}],
              itemsDesktopSmall : [991,3],
              itemsTablet : [769,2],
              itemsMobile : [413,1],
              nav : {$show_nav_carousel|escape:'html':'UTF-8'},
              navText: ['<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="6px" height="8px"><path fill-rule="evenodd" fill="rgb(134, 134, 134)" d="M0.517,3.870 L5.546,7.351 L5.546,0.389 L0.517,3.870 Z"></path></svg>', '<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="6px" height="8px"><path fill-rule="evenodd" fill="rgb(134, 134, 134)" d="M5.483,3.870 L0.454,7.351 L0.454,0.389 L5.483,3.870 Z"></path></svg>'],
              responsiveClass:true,
                responsive:{
                  0:{
                    items:1
                  },
                  414:{
                    items:2
                  },
                  992:{
                    items:3
                  },
                  1200:{
                    items:{$nb_products_carousel|escape:'html':'UTF-8'}
                  }
                }
          });
          numberOfVisibleSlides = {$nb_products_carousel|escape:'html':'UTF-8'};
          if (numberOfVisibleSlides > 4) {
            var zoom = containerWidth / (articleWidth * numberOfVisibleSlides);
            $('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} article.product-miniature').css('zoom', zoom);
          }
          {else}
          var carousel_{$productseverywhere_hook|escape:'html':'UTF-8'} = productseverywhere_container.slick({
              infinite: true,
              slidesToShow: {$nb_products_carousel|escape:'html':'UTF-8'},
              autoplay: {$autoplay_carousel|escape:'html':'UTF-8'},
              swipeToSlide: true,
              arrows: {$show_nav_carousel|escape:'html':'UTF-8'},
              //dots: {$show_nav_carousel|escape:'html':'UTF-8'},
              useTransform: false,
              mobileFirst: true,
              respondTo: respondTo,
              responsive: [
                  {
                      breakpoint: 1200,
                      settings: {
                          useTransform: true,
                          variableWidth: {if $nb_products > 3 || $nb_products eq 0}false{else}true{/if},
                          slidesToShow: {$nb_products_carousel|escape:'html':'UTF-8'}
                      }
                  },
                  {
                      breakpoint: 992,
                      settings: {
                          slidesToShow: 4
                      }
                  },
                  {
                      breakpoint: 768,
                      settings: {
                          slidesToShow: 3
                      }
                  },
                  {
                      breakpoint: 334,
                      settings: {
                          slidesToShow: 2
                      }
                  },
                  {
                      breakpoint: 0,
                      settings: {
                          slidesToShow: 1
                      }
                  }
              ]
          });
          {if $productseverywhere_theme == 'guinealandia'}
          $('.productseverywhere-container-all .slick-track article .thumbnail-container a').each(function(){
            $(this).addClass('viewed-products');
          });
          {/if}
          if (numberOfProducts !== 0 && numberOfProducts < numberOfVisibleSlides) {
              productseverywhere_container.slick('unslick');
          } else if (parseInt(containerWidth / articleWidth) == numberOfVisibleSlides) {
              //productseverywhere_container.slick('unslick');
          } else {
              {if ($productseverywhere_action == 'quickview' || $productseverywhere_action === 1)}
                  {if $productseverywhere_product_quickview}
                      productseverywhere_container.slick('unslick');
                      setTimeout(function(){
                          productseverywhere_container.slick('init');
                      }, 100);
                  {/if}
              {else}
              //$('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} article.product-miniature').css('width', articleWidth + 'px');
              {/if}
              {if $productseverywhere_theme != 'AngarTheme'}
              var translate3d_width = ((containerWidth / numberOfVisibleSlides) + articleWidth) / 2;
              $('.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'} .slick-track').css('transform', 'translate3d(-' + translate3d_width + 'px, 0px, 0px)');
              {/if}
          }
          var slick_track_width = $('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} div.slick-track').width();
          var slick_slide_width = $('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} div.slick-slide').width();
          /*$('body').on('DOMSubtreeModified', $('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} div.slick-slide'), function(){
              $('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} div.slick-slide').css('width', slick_slide_width);
          });
          $('body').on('DOMSubtreeModified', $('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} div.slick-track'), function(){
              $('div.productseverywhere-{$productseverywhere_hook|escape:"html":"UTF-8"} div.slick-track').css('width', slick_track_width);
          });*/
          $(window).on('resize', function(){
              $('.productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}').slick('setPosition');
              setTimeout(function(){
                  //$('.productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}').slick();
              }, 500);
              //productseverywhere_container.slick('reinit');
              //$('.productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}').slick('refresh').slick('reinit');
          });
          productseverywhere_container.slick('refresh');
          {/if}
          if (typeof prepareBlockLayeredAfterPLA !== 'undefined') {
              prepareBlockLayeredAfterPLA();
          }
          {if $group_by_tabs eq true}
          setTimeout(function(){
              productseverywhere_container.slick('refresh');
              $('.productseverywhere-tabberlive .tabbernav li').on('click', function() {
                productseverywhere_container.slick('refresh');
              });
          }, 1000);
          {/if}
{if $group_by_tabs eq true}
setTimeout(function () {
  var $nav = $('.productseverywhere-tabberlive .tabbernav');

  if (!$nav.length) return;

  // nie dodawaj drugi raz
  if ($nav.find('.pe-all-products').length) return;

//   var allProductsUrl = '{$block_title_link|escape:"html":"UTF-8"}';

  var allProductsUrl = '/produkty';

  var $li = $(
    '<li class="pe-all-products custom-link ">' +
      '<a href="' + allProductsUrl + '" class="pe-all-products__link" rel="nofollow">' +
        'Zobacz wszystkie produkty <span aria-hidden="true">→</span>' +
      '</a>' +
    '</li>'
  );

  $nav.append($li);
}, 0);
{/if}
          {if $productseverywhere_action == 'addtocart'}
          setTimeout(function(){
              productseverywhere_container.slick('refresh');
          }, 500);
          {/if}
          $('.productseverywhere-carousel.productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}').css('visibility', 'visible');
      }
    </script>
    {if version_compare($smarty.const._PS_VERSION_,'1.7.8','>=') && $productseverywhere_theme != 'guinealandia'}
      {literal}
      <style>
          .slick-initialized .slick-slide {display: block;}
          .slick-slide div {margin: 0 auto;}
      </style>
      {/literal}
    {/if}
  {/if}
  {if $productseverywhere_theme == 'theme_ecolife_digital1' || $productseverywhere_theme == 'extreme_sport'}
  {assign var=productseverywhere_theme_classes value=''}
  {else}
  {assign var=productseverywhere_theme_classes value='products-grid'}
  {/if}
  {if version_compare($smarty.const._PS_VERSION_,'1.7','>=')}
    {if $productseverywhere_theme == 'tv_electronic_electron_1_7_v1'}
        <div id="products" class="grid">
    {/if}

    
    <div id="js-product-list"
         class="{if $productseverywhere_theme == 'laber_complex_home7'}laberthemes {/if}{if $group_by_tabs eq true}tabbertab{/if} {if $productseverywhere_theme != 'adasrebro' && $productseverywhere_theme != 'multi_sport' && $productseverywhere_theme != 'grainfoodmarket' && $productseverywhere_theme != 'grainfoodmarket_child' && $productseverywhere_theme != 'modez' && $productseverywhere_theme != 'ZOneTheme' && version_compare($smarty.const._PS_VERSION_,'1.7.9','<')}container{/if} productseverywhere-container-all productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}{if isset($position_class) && ($productseverywhere_hook == 'hookDisplayBanner' || $productseverywhere_hook == 'topWidthSticky')} {$position_class|escape:'html':'UTF-8'}{/if} {$productseverywhere_theme|escape:'html':'UTF-8'}"
            {if $productseverywhere_hook == 'hookDisplayProductButtons'} style="display: none;" {/if}
    >
      <section class="{if $productseverywhere_theme != 'laber_complex_home7' && $productseverywhere_theme != 'Monaco'}featured-products{else}title_block{/if} productseverywhere-section clearfix section-title new-product moduletable {if $productseverywhere_theme == 'multi_sport'}linia_tytul{/if}">
      {if $productseverywhere_theme == 'laber_complex_home7'}
          <h3 class="products-section-title">
              {if $block_title_link != ''}<a href="{$block_title_link|escape:'html':'UTF-8'}" title="{$block_title|escape:'html':'UTF-8'}" rel="nofollow">{/if}
              {$block_title|escape:'html':'UTF-8'}
              {if $block_title_link != ''}</a>{/if}
          </h3>
      {elseif $productseverywhere_theme == 'transformer'}
          <div class="title_block flex_container title_align_1 title_style_0 sttext_item_header">
              <div class="flex_child title_flex_left"></div>
              <div class="title_block_inner">
                  {if $block_title_link != ''}<a href="{$block_title_link|escape:'html':'UTF-8'}" title="{$block_title|escape:'html':'UTF-8'}" rel="nofollow">{/if}
                  {$block_title|escape:'html':'UTF-8'}
                  {if $block_title_link != ''}</a>{/if}
              </div>
              <div class="flex_child title_flex_right"></div>
          </div>
      {else}
          <h2 class="h2 products-section-title revealOnScroll animated fadeInUp module-tilte {if $productseverywhere_theme == 'multi_sport'}tytuly{elseif $productseverywhere_theme == 'AngarTheme'}index_title{/if}">
              {if $block_title_link != ''}<a href="{$block_title_link|escape:'html':'UTF-8'}" title="{$block_title|escape:'html':'UTF-8'}" rel="nofollow">{/if}
              {$block_title|escape:'html':'UTF-8'}
              {if $block_title_link != ''}</a>{/if}
          </h2>
      {/if}
      <div class="{if $productseverywhere_theme == 'grainfoodmarket' || $productseverywhere_theme == 'grainfoodmarket_child'}an_homeproducts-products{/if} product-list js-product-list {$productseverywhere_theme_classes|escape:'html':'UTF-8'}{if $productseverywhere_theme == 'PRS01012' || $productseverywhere_theme == 'PRS01011'} products{/if}"{if $productseverywhere_theme == 'AngarTheme'} id="content-wrapper"{/if}>
        {if $productseverywhere_theme == 'tv_electronic_electron_1_7_v1'}
            <div class="tvgrid-list-view-product">
        {/if}
        <div class="js-custom-element" style="position: relative;"></div>
          <div
              class="product-list-wrapper clearfix js-product-list-view productseverywhere_{$productseverywhere_id|escape:'html':'UTF-8'} {if $carousel eq true}{if $productseverywhere_theme == 'grainfoodmarket' || $productseverywhere_theme == 'grainfoodmarket_child'}owl-carousel{/if} productseverywhere-carousel productseverywhere-{$productseverywhere_hook|escape:'html':'UTF-8'}{if $productseverywhere_theme != 'adasrebro' && $productseverywhere_theme != 'ZOneTheme' && $productseverywhere_theme != 'guinealandia'} products row grid product_content {if $productseverywhere_theme == 'PRS01012' || $productseverywhere_theme == 'PRS01011'} product_list grid gridcount{/if}{/if}{else}{if $productseverywhere_theme == 'PRS01012' || $productseverywhere_theme == 'PRS01011'} product_list grid gridcount{else} products row grid product_content{/if}{/if}{if $productseverywhere_theme == 'ZOneTheme'} grid columns-4{/if}"
              {if $carousel eq true && $productseverywhere_products|@count > 1}style="visibility: hidden;"{/if}
          >
              {if $productseverywhere_theme == 'theme_ecolife_digital1'}
                  {foreach from=$productseverywhere_products item="product"}
                    {block name='product_miniature'}
                      <div class="item-product {if $postheme.cate_product_per_row == 1}product_per_3 col-xs-12 col-sm-6 col-md-6 col-lg-4 col-xl-4 {else if $postheme.cate_product_per_row == 2}product_per_4 col-xs-12 col-sm-6 col-md-6 col-lg-4 col-xl-3{else if $postheme.cate_product_per_row == 3 }product_per_5 col-xs-12 col-sm-6 col-md-6 col-lg-4 col-xl-3{/if}">
                          {include file='catalog/_partials/miniatures/product.tpl' product=$product}
                      </div>
                    {/block}
                  {/foreach}
              {elseif $productseverywhere_theme == 'multi_sport'}
                  {if $carousel eq true && $show_nav_carousel == 'true'}
                      <div class="SliderNavigation" style="margin-bottom: inherit;">
                          <a class="btn prev sliderfeature_prev">&nbsp;</a>
                          <a class="btn next sliderfeature_next">&nbsp;</a>
                      </div>
                  {/if}
                  {if $carousel eq true}
                      <ul id="feature-carousel" class="product_list">
                  {else}
                      <ul id="feature-grid" class="special_grid product_list grid row gridcount">
                  {/if}
                  {foreach from=$productseverywhere_products item="product"}
                      <li class="{if $carousel eq true}item{else}product_item col-xs-12 col-sm-6 col-md-4 col-lg-3{/if}">
                          {include file="catalog/_partials/miniatures/product.tpl" product=$product}
                      </li>
                  {/foreach}
                  </ul>
              {elseif $productseverywhere_theme == 'laber_complex_home7'}
                  {if !$carousel}
                      <div  class="laberProductGrid laberProducts">
                          <div class="row">
                              {foreach from=$productseverywhere_products item="product" name=product_list}
                                  {block name='product_miniature'}
                                      {include file='catalog/_partials/miniatures/productGrid.tpl' product=$product product_list=$smarty.foreach.product_list.iteration}
                                  {/block}
                              {/foreach}
                          </div>
                      </div>
                  {else}
                      <div class="LabProductFilter laberProductGrid laberthemes">
                          <div class="LabProductFilterPe">
                              {foreach from=$productseverywhere_products item="product" name=product_list}
                                  {if isset($product.id_product)}
                                      <div class="item-inner ajax_block_product">
                                          <div class="product">
                                              {block name='product'}
                                                  {include file="catalog/_partials/miniatures/product.tpl" product=$product product_list=$smarty.foreach.product_list.iteration}
                                              {/block}
                                          </div>
                                      </div>
                                  {/if}
                              {/foreach}
                          </div>
                      </div>
                  {/if}
              {elseif $productseverywhere_theme == 'transformer'}
                  {foreach from=$productseverywhere_products item="product"}
                    {block name='product_miniature'}
                      <div class="products product_list grid">
                          {include file='catalog/_partials/miniatures/product.tpl' product=$product}
                      </div>
                    {/block}
                  {/foreach}
              {elseif $productseverywhere_theme == 'leo_frido'}
                  {block name='product_list'}
                      <div class="products">
                          {include file='catalog/_partials/miniatures/leo_col_products.tpl' products=$productseverywhere_products}   
                      </div>
                  {/block}
              {elseif $productseverywhere_theme == 'PRS01012' || $productseverywhere_theme == 'PRS01011'}
                {foreach from=$productseverywhere_products item="product"}
                  {block name='product_miniature'}
                    <article class="product_item col-xs-12 col-sm-6 col-md-6 col-lg-3">
                      {include file='catalog/_partials/miniatures/product-listgrid.tpl' product=$product}
                    </article>
                  {/block}
                {/foreach}
              {elseif $productseverywhere_theme == 'classic_theme5'}
                  <div id="box-product-grid" class="horizontal_mode">
                      <div class="row">
                          {foreach from=$productseverywhere_products item="product"}
                              {block name='product_miniature'}
                                  {include file='catalog/_partials/miniatures/product.tpl' product=$product FIELD_nbPerRow=4 productClasses="col-xs-6 col-lg-4 col-xl-3"}
                              {/block}
                          {/foreach}
                      </div>
                  </div>
              {else}
                  {foreach from=$productseverywhere_products item="product"}
                      {block name='product_miniature'}
                          {if version_compare($smarty.const._PS_VERSION_,'1.7.8','>=')}
                              {include file='catalog/_partials/miniatures/product.tpl' product=$product productClasses="product_item col-xs-12 col-sm-6 col-md-4 col-lg-3"}
                          {else}
                              {include file='catalog/_partials/miniatures/product.tpl' product=$product}
                          {/if}
                      {/block}
                  {/foreach}
              {/if}
          </div>
        {if $productseverywhere_theme == 'tv_electronic_electron_1_7_v1'}
        </div>
        {/if}
      </div>
      </section>
    </div>
    {if $productseverywhere_theme == 'tv_electronic_electron_1_7_v1'}
    </div>
    {/if}
  {/if}
  {if version_compare($smarty.const._PS_VERSION_,'1.7','>=')}
  <script>
    {literal}
    //https://github.com/jfriend00/docReady
    (function(funcName, baseObj) {
      funcName = funcName || "docReady";
      baseObj = baseObj || window;
      var readyList = [];
      var readyFired = false;
      var readyEventHandlersInstalled = false;
      function ready() {
        if (!readyFired) {
          readyFired = true;
          for (var i = 0; i < readyList.length; i++) {
            readyList[i].fn.call(window, readyList[i].ctx);
          }
          readyList = [];
        }
      }
  
      function readyStateChange() {
        if ( document.readyState === "complete" ) {
          ready();
        }
      }
      baseObj[funcName] = function(callback, context) {
        if (typeof callback !== "function") {
          throw new TypeError("callback for docReady(fn) must be a function");
        }
        if (readyFired) {
          setTimeout(function() {callback(context);}, 1);
          return;
        } else {
          readyList.push({fn: callback, ctx: context});
        }
        if (document.readyState === "complete") {
          setTimeout(ready, 1);
        } else if (!readyEventHandlersInstalled) {
          if (document.addEventListener) {
            document.addEventListener("DOMContentLoaded", ready, false);
            window.addEventListener("load", ready, false);
          } else {
            document.attachEvent("onreadystatechange", readyStateChange);
            window.attachEvent("onload", ready);
          }
          readyEventHandlersInstalled = true;
        }
      }
    })("docReady", window);
    {/literal}
    {if ($productseverywhere_product_quickview || $productseverywhere_product_addtocart) && ($productseverywhere_action == '' || !$productseverywhere_action)}
      docReady(hideQuickView);
      function hideQuickView() {
        $(".productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}").remove();
      }
    {/if}
    {if ($productseverywhere_action == 'quickview' || $productseverywhere_action == 'addtocart' || $productseverywhere_action === 1)}
      docReady(showQuickView);
      function showQuickView() {
        {if $productseverywhere_product_quickview || $productseverywhere_product_addtocart}
          $(".quickview .productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}").show();
          {if $productseverywhere_theme == 'leo_xprocal'}
          setTimeout(function(){
              if ($('.productseverywhere-container-all .leo_cart_quantity').val() == '1') {
                  $('.productseverywhere-container-all .leo_cart_quantity').val(1);
              }
          }, 500);
          {/if}
        {else}
          $(".quickview .productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}").hide();
        {/if}
      }
    {/if}
    {if $productseverywhere_product_buttons && $productseverywhere_action != 'quickview' && $productseverywhere_action != 'addtocart' && $productseverywhere_action !== 1}
      docReady(showProductButtons);
      function showProductButtons() {
        $(".productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'}").show();
      }
    {/if}
    {if $carousel && ($productseverywhere_product_quickview || $productseverywhere_product_addtocart) && version_compare($smarty.const._PS_VERSION_,'1.7','>=')}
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
          {if $productseverywhere_theme == 'ZOneTheme'}
              //$('div.ZOneTheme.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'} div.product-list-wrapper').removeClass('grid');
              if (productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'}.width() < 430) {
                  $('div.ZOneTheme.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'} div.product-list-wrapper').removeClass('columns-4').addClass('columns-2');
              }
              if (productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'}.width() > 430 && productsEverywhereSelector{$productseverywhere_hook|escape:'html':'UTF-8'}.width() < 850) {
                  $('div.ZOneTheme.productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'} div.product-list-wrapper').removeClass('columns-4').addClass('columns-3');
              }
          {/if}
          {if $productseverywhere_theme == 'leo_xprocal'}
          if ($('.productseverywhere-container-all .leo_cart_quantity').val() == '1') {
              $('.productseverywhere-container-all .leo_cart_quantity').val(1);
          }
          {/if}
          {if $productseverywhere_theme == 'Monaco'}
            $('.productseverywhere-container-all section.productseverywhere-section').css('text-align', 'center');
          {/if}
          $(".productseverywhere-container_{$productseverywhere_hook|escape:'html':'UTF-8'} .products").css('justify-content','center');
          {if ($productseverywhere_display_on == '3' || $productseverywhere_display_on == '4')}
              $("nav.pagination .js-search-link").on("click", function(e) {
                  e.stopPropagation();
              });
              var urlParamsPe = new URLSearchParams(window.location.search);
              if (urlParamsPe.has('page')) {
                  $('html, body').animate({
                      scrollTop: $("#products div.product_list").offset().top - 150
                  }, 2000);
              }
          {/if}
      }
  </script>
  {/if}
  
  <script>
document.addEventListener("DOMContentLoaded", function () {
  if (typeof window.jQuery === "undefined") return;

  var $ = window.jQuery;

  var $target = $(".js-custom-element").first();
  if (!$target.length) return;

  var $htmlBanner = $('.cb-wrapper.info-products-slider .cb-item').first();

  if (!$htmlBanner.length) {
    $htmlBanner = $('.cb-wrapper.info-products-slider [id^="cb-"]').first();
  }

  if (!$htmlBanner.length) return;

  $target.append($htmlBanner);

  var $wrapper = $('.cb-wrapper.info-products-slider');
  if ($wrapper.find('.cb-item, [id^="cb-"]').length === 0) {
    $wrapper.remove();
  }
});
</script>
