{include file="orderforms/standard_cart/common.tpl"}

<div id="order-standard_cart" class="nh-order-shell">
    <div class="nh-order-intro">
        <span class="label-text">Sipariş Akışı</span>
        <h1 class="section-title">
            {if $productGroup.headline}
                {$productGroup.headline}
            {elseif $productGroup.name}
                {$productGroup.name}
            {else}
                NovaHost Paketleri
            {/if}
        </h1>
        <p class="section-desc">
            {if $productGroup.tagline}
                {$productGroup.tagline}
            {else}
                İhtiyacınıza uygun paketi seçin, yapılandırın ve siparişi birkaç adımda tamamlayın.
            {/if}
        </p>
    </div>

    {if $errormessage}
        <div class="alert alert-danger">{$errormessage}</div>
    {elseif !$productGroup}
        <div class="alert alert-info">{lang key='orderForm.selectCategory'}</div>
    {/if}

    <div class="nh-order-toolbar">
        {include file="orderforms/standard_cart/sidebar-categories-collapsed.tpl"}
    </div>

    <div class="pricing-grid nh-order-grid">
        {foreach $products as $product}
            <div class="pricing-card{if $product@iteration == 2} featured{/if}">
                {if $product@iteration == 2}
                    <div class="pricing-badge">Öne Çıkan</div>
                {/if}

                <div class="pricing-plan">
                    {if $product.stockControlEnabled}
                        {$product.qty} {$LANG.orderavailable}
                    {else}
                        NovaHost Paketi
                    {/if}
                </div>

                <div class="sc-name" style="margin-bottom:var(--sp-4);">{$product.name}</div>
                <div class="pricing-amount">
                    {if $product.bid}
                        {$product.displayprice}
                    {else}
                        {$product.pricing.minprice.price}
                    {/if}
                </div>
                <div class="pricing-period">
                    {if !$product.bid}
                        {if $product.pricing.minprice.cycle eq "monthly"}
                            {$LANG.orderpaymenttermmonthly}
                        {elseif $product.pricing.minprice.cycle eq "quarterly"}
                            {$LANG.orderpaymenttermquarterly}
                        {elseif $product.pricing.minprice.cycle eq "semiannually"}
                            {$LANG.orderpaymenttermsemiannually}
                        {elseif $product.pricing.minprice.cycle eq "annually"}
                            {$LANG.orderpaymenttermannually}
                        {elseif $product.pricing.minprice.cycle eq "biennially"}
                            {$LANG.orderpaymenttermbiennially}
                        {elseif $product.pricing.minprice.cycle eq "triennially"}
                            {$LANG.orderpaymenttermtriennially}
                        {else}
                            {$LANG.startingfrom}
                        {/if}
                    {/if}
                </div>

                {if $product.featuresdesc}
                    <p class="section-desc" style="font-size:0.95rem; margin-bottom:0;">{$product.featuresdesc}</p>
                {/if}

                <div class="pricing-divider"></div>

                <div class="pricing-features">
                    {foreach $product.features as $feature => $value}
                        <div class="pricing-feature">
                            <svg class="pf-check" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                                <polyline points="20 6 9 17 4 12"/>
                            </svg>
                            <span><strong>{$value}</strong> {$feature}</span>
                        </div>
                    {/foreach}
                </div>

                <a href="{$product.productUrl}" class="btn btn-primary btn-lg" style="justify-content:center;">
                    {$LANG.ordernowbutton}
                </a>
            </div>
        {/foreach}
    </div>
</div>

{include file="orderforms/standard_cart/recommendations-modal.tpl"}

