<?php
/**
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
*/

if (!defined('_PS_VERSION_')) {
    exit;
}

include_once(_PS_MODULE_DIR_.'productseverywhere/classes/ProductsEverywhereConfiguration.php');

class ProductsEverywhere extends Module
{
    private $templateFile;
    private $useCache = false;
    protected $tabClassName = 'AdminProductsEverywhere';

    public function __construct()
    {
        $this->name = 'productseverywhere';
        $this->tab = 'front_office_features';
        $this->version = '1.1.6';
        $this->author = 'idnovate';
        $this->module_key = 'baa50161f6d9b8b10d863596c8e2cb47';
        $this->addons_id_product = '45104';
        $this->module_path = $this->_path;

        parent::__construct();

        $this->displayName = $this->l('Products carousel and slider');
        $this->description = $this->l('Products carousel and slider. Show products everywhere in your shop. You can configure which products do you want to show, what will be his audience and where will be shown them in the shop.');

        $this->ps_versions_compliancy = array('min' => '1.6', 'max' => _PS_VERSION_);

        if (version_compare(_PS_VERSION_, '1.6', '<')) {
            $tab_name = $this->l('Admin Carousel and Slider');
            $tab_name_ajax = $this->l('Admin Carousel and Slider Ajax');
        } else {
            $tab_name = $this->l('Admin Products carousel and slider');
            $tab_name_ajax = $this->l('Admin Products carousel and slider Ajax');
        }

        $this->tabs[] = array(
            'class_name' => 'AdminProductsEverywhere',
            'name' => $tab_name,
            'visible' => false
        );

        $this->tabs[] = array(
            'class_name' => 'AdminProductsEverywhereAjax',
            'name' => $tab_name_ajax,
            'visible' => false
        );

        if (!class_exists('Mobile_Detect') && !defined('_TB_VERSION_')) {
            if (version_compare(_PS_VERSION_, '1.5', '<')) {
                include_once(_PS_MODULE_DIR_.$this->name.'/backward_compatibility/Mobile_Detect.php');
            } elseif (version_compare(_PS_VERSION_, '9', '>=')) {
                include_once(_PS_VENDOR_DIR_.'mobiledetect/mobiledetectlib/src/MobileDetect.php');
            } elseif (version_compare(_PS_VERSION_, '1.7', '>=')) {
                include_once(_PS_VENDOR_DIR_.'mobiledetect/mobiledetectlib/Mobile_Detect.php');
            } else {
                include_once(_PS_TOOL_DIR_.'mobile_Detect/Mobile_Detect.php');
            }
        }

        if (version_compare(_PS_VERSION_, '1.7', '>=')) {
            $this->templateFile = 'module:'.$this->name.'/views/templates/hook/productseverywhere.tpl';
        } elseif (version_compare(_PS_VERSION_, '1.6', '>=')) {
            $this->templateFile = 'productseverywhere16.tpl';
        } else {
            $this->templateFile = 'productseverywhere.tpl';
        }

        $this->warning = $this->getWarnings(false);
    }

    public function install()
    {
        return parent::install()
               && $this->initSQL()
               && $this->installTabs()
               && $this->addAdminTab()
               && $this->registerHooks();
    }

    public function uninstall()
    {
        return parent::uninstall()
               && $this->uninstallSQL()
               && $this->uninstallTabs()
               && $this->unregisterHooks();
    }

    public function getContent()
    {
        if ((version_compare(_PS_VERSION_, '1.5.0.13', '<') && Module::isInstalled('productseverywhere'))
            || (version_compare(_PS_VERSION_, '1.5.0.13', '>=') && Module::isEnabled('productseverywhere'))) {
            $this->installTabs();
        }

        Tools::redirectAdmin('index.php?controller='.$this->tabs[0]['class_name'].'&token='.Tools::getAdminTokenLite($this->tabs[0]['class_name']));
    }

    public function hookDisplayHeader()
    {
        if (ProductsEverywhereConfiguration::isActiveCarouselConfig()) {
            if (version_compare(_PS_VERSION_, '1.7', '>=')) {
                $this->context->controller->addJS($this->_path.'/views/js/slick.min.js');
                $this->context->controller->addCSS($this->_path.'views/css/slick.min.css', 'all');
            }
            if (version_compare(_PS_VERSION_, '1.7', '<')) {
                if (version_compare(_PS_VERSION_, '1.6.1', '>=')) {
                    $this->context->controller->addJqueryPlugin(array('bxslider'));
                } elseif (version_compare(_PS_VERSION_, '1.6', '<')) {
                    $this->context->controller->addJqueryPlugin('serialScroll');
                    $this->context->controller->addJqueryPlugin('scrollTo');
                    $this->context->controller->addJS($this->_path.'/views/js/jquery.bxslider.min.js');
                    $this->context->controller->addCSS($this->_path.'views/css/jquery.bxslider.css', 'all');
                } else {
                    $this->context->controller->addJS(_PS_JS_DIR_.'jquery/plugins/bxslider/jquery.bxslider.min.js');
                    $this->context->controller->addCSS($this->_path.'views/css/jquery.bxslider.css', 'all');
                }
                $this->context->controller->addJS($this->_path.'/views/js/front16.js');
            }
        }
        $this->context->controller->addJS($this->_path.'/views/js/tabber.min.js');
        $this->context->controller->addCSS($this->_path.'views/css/front.css', 'all');
        $entity = $this->context->controller->php_self;
        if (!isset($entity) || is_null($entity) || $entity == '') {
            if (!empty($this->context->controller->page_name)) {
                $entity = $this->context->controller->page_name;
            } elseif (preg_match('#^'.preg_quote($this->context->shop->physical_uri, '#').'modules/([a-zA-Z0-9_-]+?)/(.*)$#', $_SERVER['REQUEST_URI'], $m)) {
                $entity = 'module-' . $m[1] . '-' . str_replace(array ('.php', '/'), array ('', '-'), $m[2]);
            } else {
                $entity = Dispatcher::getInstance()->getController();
                $entity = (preg_match('/^[0-9]/', $entity)) ? 'page_'.$entity : $entity;
            }
        }
        if ($entity != 'product' && $entity != 'category') {
            $this->context->controller->addCSS(array(
                _THEME_CSS_DIR_.'category.css'     => 'all',
                _THEME_CSS_DIR_.'product_list.css' => 'all',
            ));
            $this->context->controller->addJS(_THEME_JS_DIR_.'category.js');
        }
    }

    public function hookDisplayFooter()
    {
        $html = '';
        //$html .= $this->displayBlock('bottomWidth');
        return $html.$this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayFooterBefore()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayBanner()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayTopColumn()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayLeftColumn()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayRightColumn()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayTop()
    {
        $html = '';
        //$html .= $this->displayBlock('topWidthSticky');
        //$html .= $this->displayBlock('topWidth');
        return $html.$this->displayBlock(__FUNCTION__);
    }

    /* Homepage */
    public function hookDisplayNav()
    {
        return $this->hookDisplayNavFullWidth();
    }

    public function hookDisplayNavFullWidth()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayHome()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    /* Product */
    public function hookDisplayProductButtons()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayProductExtraContent()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayLeftColumnProduct()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayRightColumnProduct()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayFooterProduct()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayAfterProductThumbs()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayCartModalFooter($params)
    {
        if (isset($params['product']) && $params['product']) {
            return $this->displayBlock(__FUNCTION__, false, $params['product']->id);
        } else {
            return $this->displayBlock(__FUNCTION__);
        }
    }

    public function hookDisplayProductAdditionalInfo()
    {
        return $this->hookDisplayProductButtons().$this->hookDisplayRightColumnProduct();
    }

    /* Checkout */
    public function hookDisplayShoppingCart()
    {
        return $this->displayBlock('shoppingcart');
    }

    public function hookDisplayShoppingCartFooter()
    {
        return $this->displayBlock('shoppingcartfooter');
    }

    public function hookDisplayCrossSellingShoppingCart()
    {
        return $this->displayBlock('crosssellingshoppingcart');
    }

    public function hookDisplayCartExtraProductActions()
    {
        return $this->displayBlock('cartextraproductactions');
    }

    public function hookDisplayPaymentTop()
    {
        return $this->displayBlock('paymenttop');
    }

    public function hookDisplayBeforeCarrier()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayAfterCarrier()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    /* Order */
    public function hookDisplayOrderConfirmation()
    {
        return $this->displayBlock('orderconfirmation');
    }

    public function hookDisplayOrderDetail()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    /* Customer account */
    public function hookDisplayCustomerAccount()
    {
        return $this->displayBlock('customeraccount');
    }

    public function hookDisplayCustomerAccountForm()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayCustomerAccountFormTop()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayCustomerIdentityForm()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayMyAccountBlock()
    {
        return $this->displayBlock('myaccountblock');
    }

    public function hookDisplayPDFInvoice()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayAuthenticateFormBottom()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayCarrierExtraContent()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayCarrierList()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayContentWrapperBottom()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayContentWrapperTop()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayCustomerLoginFormAfter()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayWrapperBottom()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    public function hookDisplayWrapperTop()
    {
        return $this->displayBlock(__FUNCTION__);
    }

    /* Free */
    public function hookDisplayShowProductsEverywhere($params)
    {
        return $this->displayBlock('hookDisplayShowProductsEverywhere', $params['id_productseverywhere_configuration']);
    }

    public function displayBlock($hook = false, $id_productseverywhere_configuration = false, $id_related_product = false)
    {
        if (!$hook) {
            return '';
        }
        if (Tools::getValue('show_hooks_pe') === '1') {
            $hook = $this->getAvailableHooks($hook);
            $this->context->smarty->assign(array(
                'productseverywhere_hook' => $hook,
            ));
            if (version_compare(_PS_VERSION_, '1.7', '>=')) {
                return $this->context->smarty->fetch(_PS_ROOT_DIR_.'/modules/'.$this->name.'/views/templates/hook/help.tpl');
            } else {
                return $this->display(__FILE__, '/views/templates/hook/help.tpl');
            }
        }
        $configs = ProductsEverywhereConfiguration::getConfigs($hook, false, $id_productseverywhere_configuration);
        if (!$configs) {
            return '';
        }
        $output = '';
        $output_tabs = $this->context->smarty->fetch(_PS_ROOT_DIR_.'/modules/'.$this->name.'/views/templates/hook/tabs.tpl');
        $order_tabs_flag = false;
        $nb_tabs = 0;
        foreach ($configs as $config) {
            if ((bool)$config['group_by_tabs'] === true) {
                $nb_tabs++;
            }
            if ((bool)$config['group_by_tabs'] === true && $order_tabs_flag === false) {
                $tabs_first = true;
                $order_tabs_flag = true;
            } elseif ((bool)$config['group_by_tabs'] === false && $order_tabs_flag === false) {
                $tabs_first = false;
                $order_tabs_flag = true;
            }
            if (!$this->useCache || !$this->isCached($this->templateFile, $this->getCacheId('productseverywhere_'.$config['id_productseverywhere_configuration']))) {
                $display = true;
                $entity = $this->context->controller->php_self;
                if (!isset($entity) || is_null($entity) || $entity == '') {
                    if (!empty($this->context->controller->page_name)) {
                        $entity = $this->context->controller->page_name;
                    } elseif (preg_match('#^'.preg_quote($this->context->shop->physical_uri, '#').'modules/([a-zA-Z0-9_-]+?)/(.*)$#', $_SERVER['REQUEST_URI'], $m)) {
                        $entity = 'module-' . $m[1] . '-' . str_replace(array ('.php', '/'), array ('', '-'), $m[2]);
                    } else {
                        $entity = Dispatcher::getInstance()->getController();
                        $entity = (preg_match('/^[0-9]/', $entity)) ? 'page_'.$entity : $entity;
                    }
                }
                $entity_id = (int)Tools::getValue('id_'.$entity);
                switch ($config['display_on']) {
                    case '1':
                        if ($entity !== 'product') {
                            $display = false;
                        }
                        break;
                    case '2':
                        if ($entity !== 'product') {
                            $display = false;
                        } else {
                            if (!in_array((string)$entity_id, explode(';', $config['display_on_selection']))) {
                                $display = false;
                            }
                        }
                        break;
                    case '3':
                        if ($entity !== 'category') {
                            $display = false;
                        }
                        break;
                    case '4':
                        if ($entity !== 'category') {
                            $display = false;
                        } else {
                            if (!in_array((string)$entity_id, explode(';', $config['display_on_selection']))) {
                                $display = false;
                            }
                        }
                        break;
                    case '5':
                        if ($entity !== 'cms') {
                            $display = false;
                        }
                        break;
                    case '6':
                        if ($entity !== 'cms') {
                            $display = false;
                        } else {
                            if (!in_array((string)$entity_id, explode(';', $config['display_on_selection']))) {
                                $display = false;
                            }
                        }
                        break;
                    case '7':
                        if ($entity !== 'manufacturer') {
                            $display = false;
                        }
                        break;
                    case '8':
                        if ($entity !== 'manufacturer') {
                            $display = false;
                        } else {
                            if (!in_array((string)$entity_id, explode(';', $config['display_on_selection']))) {
                                $display = false;
                            }
                        }
                        break;
                    case '9':
                        if ($entity !== 'supplier') {
                            $display = false;
                        }
                        break;
                    case '10':
                        if ($entity !== 'supplier') {
                            $display = false;
                        } else {
                            if (!in_array((string)$entity_id, explode(';', $config['display_on_selection']))) {
                                $display = false;
                            }
                        }
                        break;
                    case '11':
                        if (!in_array($entity, explode(';', $config['display_on_selection']))) {
                            $display = false;
                        }
                        break;
                    default:
                }
                if (!$display) {
                    continue;
                }
                $categories = false;
                $manufacturers = false;
                $suppliers = false;
                $products = false;
                if ($config['products'] && $config['filter_by_product'] == '1') {
                    $products = implode(',', explode(';', $config['products']));
                }
                if ($config['categories'] != '') {
                    if (@json_decode($config['categories']) !== false) {
                        $categories = implode(',', json_decode($config['categories']));
                    } else {
                        $categories = implode(',', explode(';', $config['categories']));
                    }
                }
                if ($config['manufacturers'] && $config['filter_by_manufacturer'] == '1') {
                    $manufacturers = implode(',', explode(';', $config['manufacturers']));
                }
                if ($config['suppliers'] && $config['filter_by_supplier'] == '1') {
                    $suppliers = implode(',', explode(';', $config['suppliers']));
                }
                if ($entity === 'product') {
                    $id_related_product = $entity_id;
                }
                $products_to_template = ProductsEverywhereConfiguration::getProducts($this->context->language->id, $categories, $manufacturers, $suppliers, $products, $config, $entity, $id_related_product);
                if (!$products_to_template) {
                    continue;
                }
                $productseverywhere_product_buttons = false;
                $productseverywhere_product_quickview = false;
                $productseverywhere_product_addtocart = false;
                $productseverywhere_product_move_additional_info = false;
                if ($hook === 'hookDisplayProductButtons' && in_array('hookDisplayProductButtons', explode(';', $config['positions']))) {
                    $productseverywhere_product_buttons = true;
                }
                if ($hook === 'hookDisplayProductButtons' && in_array('hookDisplayProductQuickView', explode(';', $config['positions']))) {
                    $productseverywhere_product_quickview = true;
                }
                if ($hook === 'hookDisplayRightColumnProduct' && in_array('hookDisplayRightColumnProduct', explode(';', $config['positions'])) ||
                    $hook === 'hookDisplayLeftColumnProduct' && in_array('hookDisplayLeftColumnProduct', explode(';', $config['positions'])) ||
                    $hook === 'hookDisplayProductButtons' && in_array('hookDisplayProductButtons', explode(';', $config['positions']))
                ) {
                    $productseverywhere_product_move_additional_info = true;
                }
                if (version_compare(_PS_VERSION_, '1.7', '>=') && $productseverywhere_product_quickview) {
                    $productseverywhere_action = Tools::getValue('action');
                } elseif (version_compare(_PS_VERSION_, '1.6', '>=') && $productseverywhere_product_quickview) {
                    $productseverywhere_action = (int)Tools::getValue('content_only');
                } else {
                    $productseverywhere_action = 0;
                }
                if (Tools::getValue('action') === 'quickview' && $productseverywhere_product_quickview === false) {
                    continue;
                }
                if (in_array('hookDisplayCartModalFooter', explode(';', $config['positions']))) {
                    $productseverywhere_action = 'addtocart';
                    $productseverywhere_product_addtocart = true;
                }
                $hookColumn = false;
                if (strpos(strtolower($hook), 'left') !== false) {
                    $hookColumn = 'left';
                } elseif (strpos(strtolower($hook), 'right') !== false) {
                    $hookColumn = 'right';
                }
                if (defined('_TB_VERSION_')) {
                    $mobile = new MobileDetect();
                } else {
                    if (version_compare(_PS_VERSION_, '9', '>=')) {
                        $mobile = new Detection\MobileDetect();
                    } else {
                        $mobile = new Mobile_Detect();
                    }
                }
                $this->context->smarty->assign(array(
                    'productseverywhere_action' => $productseverywhere_action,
                    'productseverywhere_hook' => $hook.'_'.$config['id_productseverywhere_configuration'],
                    'productseverywhere_product_buttons' => $productseverywhere_product_buttons,
                    'productseverywhere_product_quickview' => $productseverywhere_product_quickview,
                    'productseverywhere_product_addtocart' => $productseverywhere_product_addtocart,
                    'productseverywhere_product_move_additional_info' => $productseverywhere_product_move_additional_info,
                    'productseverywhere_products' => $products_to_template,
                    'productseverywhere_theme' => version_compare(_PS_VERSION_, '1.7', '>=') ? $this->context->shop->theme->getName() : $this->context->shop->theme_name,
                    'block_title' => $config['title'],
                    'block_title_link' => $config['title_link'],
                    'isMobile' => $mobile->isMobile(),
                    'productseverywhere_id' => 'productseverywhere_'.$config['id_productseverywhere_configuration'],
                    'carousel' => (bool)$config['carousel'],
                    'nb_products_carousel' => (int)$config['nb_products_carousel'] == 0 ? 4 : $config['nb_products_carousel'],
                    'nb_products' => $config['nb_products'],
                    'autoplay_carousel' => ((bool)$config['autoplay_carousel'] === false ? 'false' : 'true'),
                    'show_nav_carousel' => ((bool)$config['show_nav_carousel'] === false ? 'false' : 'true'),
                    'group_by_tabs' => (bool)$config['group_by_tabs'],
                    'custom_js' => $config['custom_js'],
                    'custom_css' => $config['custom_css'],
                    'productseverywhere_display_on' => $config['display_on'],
                    'productseverywhere_addtocart_buttons' => (bool)Module::isEnabled('addtocartattrproductlist')
                ));
                if (version_compare(_PS_VERSION_, '1.6', '<')) {
                    $this->context->smarty->assign(array(
                        'productseverywhere_column' => $hookColumn,
                        'mediumSize' => Image::getSize(ImageType::getFormatedName('medium'))
                    ));
                }
                if (in_array('topWidthSticky', explode(';', $config['positions']))) {
                    $this->context->smarty->assign(array(
                        'position_class' => 'productseverywhere-topWidthSticky'
                    ));
                }
                if (in_array('hookDisplayBanner', explode(';', $config['positions']))) {
                    $this->context->smarty->assign(array(
                        'position_class' => 'container'
                    ));
                }
                if (!isset($this->context->smarty->tpl_vars['page'])) {
                    $this->context->smarty->assign(array(
                        'page' => array('page_name' => $this->context->controller->php_self)
                    ));
                }
            }
            if (version_compare(_PS_VERSION_, '1.7', '>=')) {
                if ((bool)$config['group_by_tabs']) {
                    $output_tabs .= $this->fetch($this->templateFile);
                } else {
                    if ($this->useCache) {
                        $output .= $this->fetch($this->templateFile, $this->getCacheId('productseverywhere_'.$config['id_productseverywhere_configuration']));
                    } else {
                        $output .= $this->fetch($this->templateFile);
                    }
                }
            } elseif (version_compare(_PS_VERSION_, '1.6', '<')) {
                if ((bool)$config['group_by_tabs']) {
                    $output_tabs .= $this->display(__FILE__, 'productseverywhere15.tpl');
                } else {
                    $output .= $this->display(__FILE__, 'productseverywhere15.tpl');
                }
            } else {
                if ((bool)$config['group_by_tabs']) {
                    $output_tabs .= $this->display(__FILE__, $this->templateFile);
                } else {
                    $output .= $this->display(__FILE__, $this->templateFile);
                }
            }
        }
        if (trim($output) == '' && $nb_tabs == 0) {
            return '';
        }
        if ($tabs_first) {
            return $output_tabs.'</div>'.$output;
        } else {
            return $output.$output_tabs.'</div>';
        }
    }

    public function getWarnings($getAll = true)
    {
        $warning = array();

        if (version_compare(_PS_VERSION_, '1.6', '>=')) {
            if (Configuration::get('PS_DISABLE_NON_NATIVE_MODULE')) {
                $warning[] = $this->l('You have to enable non PrestaShop modules at ADVANCED PARAMETERS - PERFORMANCE');
            }
        }

        if (version_compare(_PS_VERSION_, '1.5', '>=')) {
            if (Shop::isFeatureActive() && (Shop::getContext() == Shop::CONTEXT_ALL || Shop::getContext() == Shop::CONTEXT_GROUP)) {
                $warning[] = $this->l('You have to select a shop to create a new configuration.');
            }
        }

        if (count($warning) && !$getAll) {
            return $warning[0];
        }

        return $warning;
    }

    public function getAvailableHooks($hook = false)
    {
        $available_hooks = array(
            /* Homepage */
            array(
                'id' => 'hookDisplayHome',
                'name' => $this->l('Homepage'),
                'positionable' => true,
                'container' => true,
            ),
            /* All pages */
            array(
                'id' => 'hookDisplayBanner',
                'name' => $this->l('All pages - Page header top'),
                'positionable' => true,
                'container' => true,
            ),
            array(
                'id' => 'hookDisplayTop',
                'name' => $this->l('All pages - Below page menu'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayNavFullWidth',
                'name' => $this->l('All pages - Page header bottom'),
                'positionable' => true,
                'container' => true,
            ),
            array(
                'id' => 'hookDisplayWrapperTop',
                'name' => $this->l('All pages - Page content top'),
                'positionable' => true,
                'container' => true,
            ),
            array(
                'id' => 'hookDisplayContentWrapperTop',
                'name' => $this->l('All pages - Below breadcrumb'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayContentWrapperBottom',
                'name' => $this->l('All pages - Page content bottom 1'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayWrapperBottom',
                'name' => $this->l('All pages - Page content bottom 2'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayFooterBefore',
                'name' => $this->l('All pages - Footer top'),
                'positionable' => true,
                'container' => true,
            ),
            array(
                'id' => 'hookDisplayFooter',
                'name' => $this->l('All pages - Footer bottom'),
                'positionable' => true,
                'container' => true,
            ),
            array(
                'id' => 'hookTop',
                'name' => $this->l('All pages - Top'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayTopColumn',
                'name' => $this->l('All pages - Center column'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayLeftColumn',
                'name' => $this->l('All pages - Left column'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayRightColumn',
                'name' => $this->l('All pages - Right column'),
                'positionable' => true,
                'container' => false,
            ),
            /* Product */
            array(
                'id' => 'hookDisplayLeftColumnProduct',
                'name' => $this->l('Product page - Left column'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayRightColumnProduct',
                'name' => $this->l('Product page - Right column'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayProductButtons',
                'name' => $this->l('Product page - Action buttons'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayProductExtraContent',
                'name' => $this->l('Product page - Extra content'),
                'positionable' => true,
                'container' => true,
            ),
            array(
                'id' => 'hookDisplayFooterProduct',
                'name' => $this->l('Product page - Product footer'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayAfterProductThumbs',
                'name' => $this->l('Product page - Below product images'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayProductQuickView',
                'name' => $this->l('Product - Quick view'),
                'positionable' => false,
                'container' => true,
            ),
            array(
                'id' => 'hookDisplayCartModalFooter',
                'name' => $this->l('Product - Add to cart popup'),
                'positionable' => false,
                'container' => true,
            ),
            array(
                'id' => 'hookDisplayProductAdditionalInfo',
                'name' => $this->l('Product - Additional information'),
                'positionable' => false,
                'container' => true,
            ),
            /* Checkout */
            array(
                'id' => 'shoppingcart',
                'name' => $this->l('Shopping cart'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'shoppingcartextra',
                'name' => $this->l('Shopping cart - Above cart right column'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'shoppingcartfooter',
                'name' => $this->l('Shopping cart - Footer'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'crosssellingshoppingcart',
                'name' => $this->l('Shopping cart - Cross Selling section'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'cartextraproductactions',
                'name' => $this->l('Shopping cart - Extra product actions'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'paymenttop',
                'name' => $this->l('Checkout - Payment methods section'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayBeforeCarrier',
                'name' => $this->l('Checkout - Before carriers list'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayAfterCarrier',
                'name' => $this->l('Checkout - After carriers list'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayCarrierList',
                'name' => $this->l('Checkout - Extra carrier'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayCarrierExtraContent',
                'name' => $this->l('Checkout - Carriers additional content'),
                'positionable' => true,
                'container' => false,
            ),
            /* Order */
            array(
                'id' => 'orderconfirmation',
                'name' => $this->l('Order confirmation - Thank you page'),
                'positionable' => true,
                'container' => false,
            ),
            /* Customer account */
            array(
                'id' => 'hookDisplayCustomerAccountFormTop',
                'name' => $this->l('Customer - Above customer account creation form'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayCustomerAccountForm',
                'name' => $this->l('Customer - Below customer account creation form'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayCustomerIdentityForm',
                'name' => $this->l('Customer - Customer identity form'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayAuthenticateFormBottom',
                'name' => $this->l('Customer - Authentication form bottom'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'customeraccount',
                'name' => $this->l('Customer account'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayCustomerLoginFormAfter',
                'name' => $this->l('Customer account - After login form'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'hookDisplayOrderDetail',
                'name' => $this->l('Customer account - Order detail'),
                'positionable' => true,
                'container' => false,
            ),
            array(
                'id' => 'myaccountblock',
                'name' => $this->l('Customer account - Footer'),
                'positionable' => true,
                'container' => false,
            ),
            /* Invoice */
            /*array(
                'id' => 'hookDisplayPDFInvoice',
                'name' => $this->l('Invoice')
            ),*/
            /* Others */

            /* Free */
            array(
                'id' => 'hookDisplayShowProductsEverywhere',
                'name' => $this->l('TPL - To insert in a TPL page'),
                'positionable' => false,
                'container' => true,
            ),
            /* CMS */
            /*
            array(
                'id' => 'hookDisplayShowProductsEverywhereCms',
                'name' => $this->l('CMS - To insert in a CMS page')
            ),
            */
        );
        foreach ($available_hooks as $key => $available_hook) {
            $available_hooks[$key]['title'] = '';
            $available_hooks[$key]['description'] = '';
            $available_hooks[$key]['position'] = 1;
            if (version_compare(_PS_VERSION_, '1.7', '>=')) {
                $id_hook =  Hook::getIdByName(Hook::normalizeHookName(Tools::strReplaceFirst('hook', '', Tools::strtolower($available_hook['id']))));
            } else {
                $id_hook =  Hook::getIdByName($this->normalizeHookName16(Tools::strReplaceFirst('hook', '', Tools::strtolower($available_hook['id']))));
            }
            $hookObj = new Hook((int)$id_hook);
            $modules = Hook::getModulesFromHook($hookObj->id, $this->id);
            if ($modules && is_array($modules) && count($modules) > 0) {
                $available_hooks[$key]['title'] = $modules[0]['title'];
                $available_hooks[$key]['description'] = $modules[0]['description'];
                $available_hooks[$key]['position'] = $modules[0]['m.position'];
            }
            if ($hook) {
                if ($available_hooks[$key]['id'] === $hook) {
                    return $available_hooks[$key];
                }
            }
        }
        if ($hook) {
            return false;
        }
        return $available_hooks;
    }

    public static function getProductsLite($id_lang, $only_active = false, $front = false, $id_productseverywhere_configuration = 0)
    {
        if ((int)$id_productseverywhere_configuration > 0) {
            $productseverywhere_configuration = new ProductsEverywhereConfiguration((int)$id_productseverywhere_configuration);
            $selected_products = explode(';', $productseverywhere_configuration->products);
        }
        $sql = 'SELECT p.`id_product`, CONCAT(p.`reference`, " - ", pl.`name`) as name FROM `'._DB_PREFIX_.'product` p
                '.Shop::addSqlAssociation('product', 'p').'
                LEFT JOIN `'._DB_PREFIX_.'product_lang` pl ON (p.`id_product` = pl.`id_product` '.Shop::addSqlRestrictionOnLang('pl').')
                WHERE pl.`id_lang` = '.(int)$id_lang.
               ($front ? ' AND product_shop.`visibility` IN ("both", "catalog")' : '').
               ($only_active ? ' AND product_shop.`active` = 1' : '');
        $products = Db::getInstance(_PS_USE_SQL_SLAVE_)->executeS($sql);
        foreach ($products as $product) {
            $products_array[] = array(
                'id_product' => $product['id_product'],
                'name' => $product['name'],
                'selected' => isset($selected_products) && is_array($selected_products) && in_array($product['id_product'], $selected_products) ? 'selected' : ''
            );
        }
        return $products_array;
    }

    public function getDisplayOnOptions()
    {
        return array(
            array(
                'id' => '0',
                'name' => $this->l('On all available pages')
            ),
            array(
                'id' => '1',
                'name' => $this->l('Only on product pages')
            ),
            array(
                'id' => '2',
                'name' => $this->l('Only on selected product pages')
            ),
            array(
                'id' => '3',
                'name' => $this->l('Only on category pages')
            ),
            array(
                'id' => '4',
                'name' => $this->l('Only on selected category pages')
            ),
            array(
                'id' => '5',
                'name' => $this->l('Only on cms pages')
            ),
            array(
                'id' => '6',
                'name' => $this->l('Only on selected cms pages')
            ),
            array(
                'id' => '7',
                'name' => $this->l('Only on manufacturer pages')
            ),
            array(
                'id' => '8',
                'name' => $this->l('Only on selected manufacturer pages')
            ),
            array(
                'id' => '9',
                'name' => $this->l('Only on supplier pages')
            ),
            array(
                'id' => '10',
                'name' => $this->l('Only on selected supplier pages')
            ),
            array(
                'id' => '11',
                'name' => $this->l('Other pages...')
            ),
        );
    }

    public static function getDisplayOnSelection($entity, $id_productseverywhere_configuration = 0)
    {
        if ($entity === false) {
            return array();
        }
        $context = Context::getContext();
        switch ($entity) {
            case '2': //Products
                if ((int)$id_productseverywhere_configuration > 0) {
                    $productseverywhere_configuration = new ProductsEverywhereConfiguration((int)$id_productseverywhere_configuration);
                    $selected_products = explode(';', $productseverywhere_configuration->display_on_selection);
                }
                $products = ProductsEverywhere::getProductsLite($context->language->id, true, true);
                foreach ($products as $product) {
                    $products_array[] = array(
                        'id' => $product['id_product'],
                        'name' => $product['name'],
                        'selected' => isset($selected_products) && is_array($selected_products) && in_array($product['id_product'], $selected_products) ? 'selected' : ''
                    );
                }
                return $products_array;
            case '4': //Categories
                $categories_array = array();
                if (version_compare(_PS_VERSION_, '1.6.1', '>=')) {
                    $categories = Category::getAllCategoriesName(null, $context->language->id);
                } else {
                    $categories = Category::getCategories($context->language->id, false, false);
                }
                foreach ($categories as $category) {
                    $categories_array[] = array('id' => $category['id_category'], 'name' => $category['name']);
                }
                return $categories_array;
            case '6': //CMS pages
                $cms_array = array();
                $cms = CMS::getCMSPages($context->language->id, null, false, $context->shop->id);
                foreach ($cms as $page) {
                    $cms_array[] = array('id' => $page['id_cms'], 'name' => $page['meta_title'], 'link_rewrite' => $context->link->getCMSLink($page['id_cms']));
                }
                return $cms_array;
            case '8': //Manufacturers
                $manufacturers_array = array();
                $manufacturers = Manufacturer::getManufacturers(false, $context->language->id, false);
                foreach ($manufacturers as $manufacturer) {
                    $manufacturers_array[] = array('id' => $manufacturer['id_manufacturer'], 'name' => $manufacturer['name'], 'link_rewrite' => $context->link->getManufacturerLink($manufacturer['id_manufacturer']));
                }
                return $manufacturers_array;
            case '10': //Suppliers
                $suppliers_array = array();
                $suppliers = Supplier::getSuppliers(false, $context->language->id, false);
                foreach ($suppliers as $supplier) {
                    $suppliers_array[] = array('id' => $supplier['id_supplier'], 'name' => $supplier['name'], 'link_rewrite' => $context->link->getSupplierLink($supplier['id_supplier']));
                }
                return $suppliers_array;
            case '11': //Other pages
                $otherpages_array = array();
                if (version_compare(_PS_VERSION_, '1.7', '>=')) {
                    $otherpages = Meta::getAllMeta($context->language->id);
                } else {
                    $otherpages = Meta::getMetasByIdLang($context->language->id);
                }
                foreach ($otherpages as $otherpage) {
                    try {
                        if ($otherpage['page'] == 'index') {
                            $module = Module::getInstanceByName('productseverywhere');
                            $otherpages_array[] = array('id' => $otherpage['page'], 'name' => $module->l('Home page'), 'link_rewrite' => $context->link->getPageLink($otherpage['page']), 'title' => $module->l('Home page'));
                        } else {
                            $otherpages_array[] = array('id' => $otherpage['page'], 'name' => $otherpage['title'] == '' ? $otherpage['page'] : $otherpage['title'], 'link_rewrite' => $context->link->getPageLink($otherpage['page']), 'title' => $otherpage['title']);
                        }
                    } catch (Exception $e) {
                        continue;
                    }
                }
                return $otherpages_array;
            default:
                return array();
        }
    }

    public function installTabs()
    {
        if (version_compare(_PS_VERSION_, '1.7.1', '>=')) {
            return true;
        }

        foreach ($this->tabs as $myTab) {
            $this->addTab($myTab);
        }
        return true;
    }

    public function addTab($myTab)
    {
        $id_tab = Tab::getIdFromClassName($myTab['class_name']);
        if (!$id_tab) {
            $tab = new Tab();
            $tab->class_name = $myTab['class_name'];
            $tab->module = $this->name;

            if (isset($myTab['parent_class_name'])) {
                $tab->id_parent = Tab::getIdFromClassName($myTab['parent_class_name']);
            } else {
                $tab->id_parent = -1;
            }
            $languages = Language::getLanguages(false);
            foreach ($languages as $lang) {
                $tab->name[$lang['id_lang']] = $myTab['name'];
            }
            $tab->add();
        }
    }

    public function uninstallTabs()
    {
        if (version_compare(_PS_VERSION_, '1.7.1', '>=')) {
            return true;
        }
        foreach ($this->tabs as $myTab) {
            $idTab = Tab::getIdFromClassName($myTab['class_name']);
            if ($idTab) {
                $tab = new Tab($idTab);
                $tab->delete();
            }
        }
        return true;
    }

    protected function initSQL()
    {
        Db::getInstance()->Execute('
            CREATE TABLE IF NOT EXISTS `'.pSQL(_DB_PREFIX_.$this->name).'_configuration` (
                `id_productseverywhere_configuration` int(10) unsigned NOT NULL auto_increment,
                `name` VARCHAR(100) NULL,
                `positions` TEXT NULL,
                `display_on` int(2) unsigned NOT NULL DEFAULT "1",
                `display_on_selection` TEXT NULL,
                `only_same_category` tinyint(1) unsigned default 0 null,
                `only_same_brand` tinyint(1) unsigned default 0 null,
                `purchased_together` tinyint(1) unsigned default 0 null,
                `related_products` tinyint(1) unsigned default 0 null,
                `show_mobile` tinyint(1) unsigned NOT NULL DEFAULT "1",
                `show_desktop` tinyint(1) unsigned NOT NULL DEFAULT "1",
                `show_tablet` tinyint(1) unsigned NOT NULL DEFAULT "1",
                `groups` TEXT NULL,
                `filter_by_customer` tinyint(1) unsigned NULL DEFAULT 0,
                `customers` TEXT NULL,
                `filter_by_product` tinyint(1) unsigned NULL DEFAULT 0,
                `products` TEXT NULL,
                `countries` TEXT NULL,
                `zones` TEXT NULL,
                `categories` TEXT NULL,
                `filter_by_manufacturer` tinyint(1) unsigned default 0 null,
                `manufacturers` TEXT NULL,
                `filter_by_supplier` tinyint(1) unsigned default 0 null,
                `suppliers` TEXT NULL,
                `languages` TEXT NULL,
                `currencies` TEXT NULL,
                `features` TEXT NULL,
                `attributes` TEXT NULL,
                `active` tinyint(1) unsigned NOT NULL DEFAULT "0",
                `filter_prices` tinyint(1) unsigned DEFAULT "0",
                `threshold_min_price` decimal(10,3) NULL DEFAULT "0.000",
                `threshold_max_price` decimal(10,3) NULL DEFAULT "0.000",
                `threshold_price` int(1) unsigned NOT NULL DEFAULT "1",
                `filter_stock` tinyint(1) unsigned,
                `min_stock` int(10) NULL,
                `max_stock` int(10) NULL,
                `filter_weight` tinyint(1) unsigned,
                `min_weight` decimal(10,3) NULL DEFAULT "0.000",
                `max_weight` decimal(10,3) NULL DEFAULT "0.000",
                `with_discount` tinyint(1) unsigned,
                `new_products` tinyint(1) unsigned,
                `position` int(4) unsigned DEFAULT "0",
                `date_from` DATETIME,
                `date_to` DATETIME,
                `schedule` TEXT NULL DEFAULT "",
                `nb_products` int(5) unsigned NULL,
                `carousel` tinyint(1) unsigned NOT NULL DEFAULT 0,
                `nb_products_carousel` int(5) unsigned NULL DEFAULT "4",
                `autoplay_carousel` tinyint(1) unsigned NOT NULL DEFAULT 0,
                `show_nav_carousel` tinyint(1) unsigned NOT NULL DEFAULT 0,
                `group_by_tabs` tinyint(1) unsigned NOT NULL DEFAULT 0,
                `order_by`  TEXT NULL,
                `custom_css` TEXT NULL,
                `custom_js` TEXT NULL,
                `id_shop` tinyint(1) unsigned NOT NULL DEFAULT "0",
                `date_add` DATETIME,
                `date_upd` DATETIME,
            PRIMARY KEY (`id_productseverywhere_configuration`),
            KEY `id_productseverywhere_configuration` (`id_productseverywhere_configuration`)
            ) ENGINE='._MYSQL_ENGINE_.' DEFAULT CHARSET=utf8;');
        Db::getInstance()->Execute('
            CREATE TABLE IF NOT EXISTS `'.pSQL(_DB_PREFIX_.$this->name).'_configuration_lang` (
                `id_productseverywhere_configuration` int(10) unsigned NOT NULL,
                `id_lang` int(11) NOT NULL,
                `title` VARCHAR(250) NULL,
                `title_link` varchar(500) NULL DEFAULT "",
            PRIMARY KEY `id_productseverywhere_configuration_id_lang` (`id_productseverywhere_configuration`, `id_lang`),
            INDEX `id_productseverywhere_configuration_id_lang_title` (`id_productseverywhere_configuration`, `id_lang`, `title`)
            ) ENGINE='._MYSQL_ENGINE_.' DEFAULT CHARSET=utf8;');
        return true;
    }

    protected function uninstallSQL()
    {
        try {
            Db::getInstance()->Execute('CREATE TABLE IF NOT EXISTS `'.pSQL(_DB_PREFIX_.$this->name).'_configuration'.time().'` AS SELECT * FROM `'.pSQL(_DB_PREFIX_.$this->name).'_configuration`');
            Db::getInstance()->Execute('DROP TABLE IF EXISTS `'.pSQL(_DB_PREFIX_.$this->name).'_configuration`');
            Db::getInstance()->Execute('CREATE TABLE IF NOT EXISTS `'.pSQL(_DB_PREFIX_.$this->name).'_configuration_lang'.time().'` AS SELECT * FROM `'.pSQL(_DB_PREFIX_.$this->name).'_configuration_lang`');
            Db::getInstance()->Execute('DROP TABLE IF EXISTS `'.pSQL(_DB_PREFIX_.$this->name).'_configuration_lang`');
        } catch (Exception $e) {
            PrestaShopLogger::addLog('PRODUCTSEVERYWHERE UNINSTALL ERROR: '.$e->getMessage(), 1);
        }
        return true;
    }

    public function getHookModuleList()
    {
        $results = Db::getInstance(_PS_USE_SQL_SLAVE_)->executeS('
            SELECT h.id_hook, h.name as h_name, title, description, h.position, hm.position as hm_position, m.id_module, m.name, active
            FROM `' . _DB_PREFIX_ . 'hook_module` hm
            STRAIGHT_JOIN `' . _DB_PREFIX_ . 'hook` h ON (h.id_hook = hm.id_hook AND hm.id_shop = ' . (int) Context::getContext()->shop->id . ')
            STRAIGHT_JOIN `' . _DB_PREFIX_ . 'module` as m ON (m.id_module = hm.id_module AND m.id_module = '.$this->id.')
            ORDER BY hm.position');
        $list = array();
        foreach ($results as $result) {
            if (!isset($list[$result['id_hook']])) {
                $list[$result['id_hook']] = array();
            }
            $list[$result['id_hook']][$result['id_module']] = array(
                'id_hook' => $result['id_hook'],
                'title' => $result['title'],
                'description' => $result['description'],
                'hm.position' => $result['position'],
                'm.position' => $result['hm_position'],
                'id_module' => $result['id_module'],
                'name' => $result['name'],
                'active' => $result['active'],
            );
        }
        return $list;
    }

    protected function registerHooks()
    {
        $result = true;
        $result &= $this->registerHook('displayHeader')
                   && $this->registerHook('displayFooter')
                   && $this->registerHook('displayShoppingCart')
                   && $this->registerHook('displayPaymentTop')
                   && $this->registerHook('displayCustomerAccount')
                   && $this->registerHook('displayMyAccountBlock')
                   && $this->registerHook('displayOrderConfirmation')
                   && $this->registerHook('displayProductAdditionalInfo')
                   && $this->registerHook('displayShowProductsEverywhere');
        $result &= $this->registerHook('displayBanner')
                   && $this->registerHook('displayHome')
                   && $this->registerHook('displayTop')
                   && $this->registerHook('displayTopColumn')
                   && $this->registerHook('displayLeftColumn')
                   && $this->registerHook('displayRightColumn')
                   && $this->registerHook('displayNav')
                   && $this->registerHook('displayNavFullWidth')
                   && $this->registerHook('displayFooterBefore')
                   && $this->registerHook('displayProductButtons')
                   && $this->registerHook('displayLeftColumnProduct')
                   && $this->registerHook('displayRightColumnProduct')
                   && $this->registerHook('displayFooterProduct')
                   && $this->registerHook('displayProductExtraContent')
                   && $this->registerHook('displayAfterProductThumbs')
                   && $this->registerHook('displayCartModalFooter')
                   && $this->registerHook('displayOrderDetail')
                   && $this->registerHook('displayShoppingCartFooter')
                   && $this->registerHook('displayCartExtraProductActions')
                   && $this->registerHook('displayCrossSellingShoppingCart')
                   && $this->registerHook('displayCustomerAccountForm')
                   && $this->registerHook('displayCustomerAccountFormTop')
                   && $this->registerHook('displayCustomerIdentityForm')
                   && $this->registerHook('displayAuthenticateFormBottom')
                   && $this->registerHook('displayBeforeCarrier')
                   && $this->registerHook('displayAfterCarrier')
                   && $this->registerHook('displayCarrierExtraContent')
                   && $this->registerHook('displayCarrierList')
                   && $this->registerHook('displayContentWrapperBottom')
                   && $this->registerHook('displayContentWrapperTop')
                   && $this->registerHook('displayCustomerLoginFormAfter')
                   && $this->registerHook('displayWrapperBottom')
                   && $this->registerHook('displayWrapperTop')
                   && $this->registerHook('displayPDFInvoice');
        return $result;
    }

    public function peClearCache()
    {
        parent::_clearCache('productseverywhere.tpl');
    }
    
    protected function unregisterHooks()
    {
        $result = true;
        $result &= $this->unregisterHook('displayHeader')
                   && $this->unregisterHook('displayFooter')
                   && $this->unregisterHook('displayShoppingCart')
                   && $this->unregisterHook('displayPaymentTop')
                   && $this->unregisterHook('displayCustomerAccount')
                   && $this->unregisterHook('displayMyAccountBlock')
                   && $this->unregisterHook('displayOrderConfirmation')
                   && $this->unregisterHook('displayProductAdditionalInfo')
                   && $this->unregisterHook('displayShowProductsEverywhere');
        $result &= $this->unregisterHook('displayBanner')
                   && $this->unregisterHook('displayHome')
                   && $this->unregisterHook('displayNavFullWidth')
                   && $this->unregisterHook('displayFooterBefore')
                   && $this->unregisterHook('displayProductButtons')
                   && $this->unregisterHook('displayTop')
                   && $this->unregisterHook('displayTopColumn')
                   && $this->unregisterHook('displayLeftColumn')
                   && $this->unregisterHook('displayRightColumn')
                   && $this->unregisterHook('displayLeftColumnProduct')
                   && $this->unregisterHook('displayRightColumnProduct')
                   && $this->unregisterHook('displayFooterProduct')
                   && $this->unregisterHook('displayProductExtraContent')
                   && $this->unregisterHook('displayAfterProductThumbs')
                   && $this->unregisterHook('displayCartModalFooter')
                   && $this->unregisterHook('displayOrderDetail')
                   && $this->unregisterHook('displayShoppingCartFooter')
                   && $this->unregisterHook('displayCartExtraProductActions')
                   && $this->unregisterHook('displayCrossSellingShoppingCart')
                   && $this->unregisterHook('displayCustomerAccountForm')
                   && $this->unregisterHook('displayCustomerAccountFormTop')
                   && $this->unregisterHook('displayCustomerIdentityForm')
                   && $this->unregisterHook('displayAuthenticateFormBottom')
                   && $this->unregisterHook('displayBeforeCarrier')
                   && $this->unregisterHook('displayAfterCarrier')
                   && $this->unregisterHook('displayCarrierExtraContent')
                   && $this->unregisterHook('displayCarrierList')
                   && $this->unregisterHook('displayContentWrapperBottom')
                   && $this->unregisterHook('displayContentWrapperTop')
                   && $this->unregisterHook('displayCustomerLoginFormAfter')
                   && $this->unregisterHook('displayWrapperBottom')
                   && $this->unregisterHook('displayWrapperTop')
                   && $this->unregisterHook('displayPDFInvoice');
        return $result;
    }

    protected function addAdminTab()
    {
        $translations = array();
        $tabs = array(
            array(
                'tabClassName' => $this->tabClassName,
                'tabParentName' => 'AdminParentThemes',
                'tabName' => $this->l('Products carousel and slider'),
            )
        );
        foreach ($tabs as $myTab) {
            $id_tab = Tab::getIdFromClassName($myTab['tabClassName']);
            if (!$id_tab) {
                $tab = new Tab();
                $tab->class_name = $myTab['tabClassName'];
                if ($myTab['tabParentName']) {
                    $tab->id_parent = Tab::getIdFromClassName($myTab['tabParentName']);
                } else {
                    $tab->id_parent = -1;
                }
                $tab->module = $this->name;
                $translations[$this->tabClassName]['en'] = $this->l('Products carousel and slider');
                $translations[$this->tabClassName]['es'] = $this->l('Carrusel y slider de productos');
                $languages = Language::getLanguages(false);
                foreach ($languages as $lang) {
                    $tab->name[$lang['id_lang']] = isset($translations[$myTab['tabClassName']][$lang['iso_code']]) ? $translations[$myTab['tabClassName']][$lang['iso_code']] : $translations[$myTab['tabClassName']]['en'];
                }
                $tab->add();
            }
        }
        return true;
    }

    protected function getCacheId($name = null)
    {
        if ($name === null) {
            $name = $this->name;
        }
        return parent::getCacheId($name);
    }

    protected static function normalizeHookName16($hookName)
    {
        if (strtolower($hookName) == 'displayheader') {
            return 'displayHeader';
        }
        $hookAliasList = Hook::getHookAliasList();
        if (isset($hookAliasList[strtolower($hookName)])) {
            return $hookAliasList[strtolower($hookName)];
        }

        return $hookName;
    }
}
