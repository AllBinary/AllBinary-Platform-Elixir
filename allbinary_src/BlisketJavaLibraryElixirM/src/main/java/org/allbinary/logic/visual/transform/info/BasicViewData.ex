#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

defmodule BasicViewData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicViewData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :GENERICDIR, nil)
    JR.put(this, :USERDIR, nil)
    JR.put(this, :ADDRESSDIR, nil)
    JR.put(this, :BILLINGADDRESSDIR, nil)
    JR.put(this, :SHIPPINGADDRESSDIR, nil)
    JR.put(this, :COMMERCEDIR, nil)
    JR.put(this, :INVENTORYDIR, nil)
    JR.put(this, :BASKETDIR, nil)
    JR.put(this, :ITEMDIR, nil)
    JR.put(this, :MONEYDIR, nil)
    JR.put(this, :SHIPPINGDIR, nil)
    JR.put(this, :ORDERDIR, nil)
    JR.put(this, :ORDEREMAILDIR, nil)
    JR.put(this, :ORDERHISTORYDIR, nil)
    JR.put(this, :ORDERREVIEWDIR, nil)
    JR.put(this, :PAYMENTDIR, nil)
    JR.put(this, :GENERATIONDIR, nil)
    JR.put(this, :PRODUCTSDIR, nil)
    JR.put(this, :IGNOREXMLXSL, nil)
    JR.put(this, :REVIEWORDERVIEWXSL, nil)
    JR.put(this, :ORDERVIEWXSL, nil)
    JR.put(this, :INVENTORYXSL, nil)
    JR.put(this, :BASKETXSL, nil)
    JR.put(this, :CHECKOUTBASKETXSL, nil)
    JR.put(this, :MINIBASKETXSL, nil)
    JR.put(this, :BILLINGADDRESSCHANGEFORMXSL, nil)
    JR.put(this, :BILLINGADDRESSINPUTFORMXSL, nil)
    JR.put(this, :BILLINGADDRESSVIEWXSL, nil)
    JR.put(this, :SHIPPINGADDRESSCHANGEFORMXSL, nil)
    JR.put(this, :SHIPPINGADDRESSINPUTFORMXSL, nil)
    JR.put(this, :SHIPPINGADDRESSVIEWXSL, nil)
    JR.put(this, :NEWTAXADDRESSXSL, nil)
    JR.put(this, :EDITTAXADDRESSXSL, nil)
    JR.put(this, :SHIPPINGMETHODSXSL, nil)
    JR.put(this, :ORDERCUSTOMEREMAILVIEWXSL, nil)
    JR.put(this, :ORDERMANAGEREMAILVIEWXSL, nil)
    JR.put(this, :EDITCUSTOMERXSL, nil)
    JR.put(this, :ORDERHISTORYXSL, nil)
    JR.put(this, :PAYMENTVIEWXSL, nil)
    JR.put(this, :SUMMARYXSL, nil)
    JR.put(this, :PAYMENTGATEWAYOPTIONSXSL, nil)
    JR.put(this, :MAKEPAYMENTVIEWXSL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :GENERICDIR, "generic/")
        JR.rput(this, :USERDIR, JR.str(JR.get(this, :GENERICDIR)) <> "user/")
        JR.rput(this, :ADDRESSDIR, JR.str(JR.get(this, :USERDIR)) <> "address/")
        JR.rput(this, :BILLINGADDRESSDIR, JR.str(JR.get(this, :ADDRESSDIR)) <> "billing/")
        JR.rput(this, :SHIPPINGADDRESSDIR, JR.str(JR.get(this, :ADDRESSDIR)) <> "shipping/")
        JR.rput(this, :COMMERCEDIR, JR.str(JR.get(this, :USERDIR)) <> "commerce/")
        JR.rput(this, :INVENTORYDIR, JR.str(JR.get(this, :COMMERCEDIR)) <> "inventory/")
        JR.rput(this, :BASKETDIR, JR.str(JR.get(this, :INVENTORYDIR)) <> "basket/")
        JR.rput(this, :ITEMDIR, JR.str(JR.get(this, :INVENTORYDIR)) <> "item/")
        JR.rput(this, :MONEYDIR, JR.str(JR.get(this, :COMMERCEDIR)) <> "money/")
        JR.rput(this, :SHIPPINGDIR, JR.str(JR.get(this, :COMMERCEDIR)) <> "shipping/")
        JR.rput(this, :ORDERDIR, JR.str(JR.get(this, :INVENTORYDIR)) <> "order/")
        JR.rput(this, :ORDEREMAILDIR, JR.str(JR.get(this, :ORDERDIR)) <> "email/")
        JR.rput(this, :ORDERHISTORYDIR, JR.str(JR.get(this, :ORDERDIR)) <> "history/")
        JR.rput(this, :ORDERREVIEWDIR, JR.str(JR.get(this, :ORDERDIR)) <> "review/")
        JR.rput(this, :PAYMENTDIR, JR.str(JR.get(this, :MONEYDIR)) <> "payment/")
        JR.rput(this, :GENERATIONDIR, JR.str(JR.get(this, :GENERICDIR)) <> "generation/")
        JR.rput(this, :PRODUCTSDIR, JR.str(JR.get(this, :GENERICDIR)) <> "products/")
        JR.rput(this, :IGNOREXMLXSL, JR.str(JR.get(this, :GENERICDIR)) <> "ignoreXmlView.xsl")
        JR.rput(this, :REVIEWORDERVIEWXSL, JR.str(JR.get(this, :ORDERREVIEWDIR)) <> "reviewOrderView.xsl")
        JR.rput(this, :ORDERVIEWXSL, JR.get(this, :REVIEWORDERVIEWXSL))
        JR.rput(this, :INVENTORYXSL, JR.str(JR.get(this, :INVENTORYDIR)) <> "inventory.xsl")
        JR.rput(this, :BASKETXSL, JR.str(JR.get(this, :BASKETDIR)) <> "basket.xsl")
        JR.rput(this, :CHECKOUTBASKETXSL, JR.str(JR.get(this, :BASKETDIR)) <> "staticBasket.xsl")
        JR.rput(this, :MINIBASKETXSL, JR.str(JR.get(this, :BASKETDIR)) <> "miniBasket.xsl")
        JR.rput(this, :BILLINGADDRESSCHANGEFORMXSL, JR.str(JR.get(this, :BILLINGADDRESSDIR)) <> "billingAddressChangeForm.xsl")
        JR.rput(this, :BILLINGADDRESSINPUTFORMXSL, JR.str(JR.get(this, :BILLINGADDRESSDIR)) <> "billingAddressInputForm.xsl")
        JR.rput(this, :BILLINGADDRESSVIEWXSL, JR.str(JR.get(this, :BILLINGADDRESSDIR)) <> "billingAddressView.xsl")
        JR.rput(this, :SHIPPINGADDRESSCHANGEFORMXSL, JR.str(JR.get(this, :SHIPPINGADDRESSDIR)) <> "shippingAddressChangeForm.xsl")
        JR.rput(this, :SHIPPINGADDRESSINPUTFORMXSL, JR.str(JR.get(this, :SHIPPINGADDRESSDIR)) <> "shippingAddressInputForm.xsl")
        JR.rput(this, :SHIPPINGADDRESSVIEWXSL, JR.str(JR.get(this, :SHIPPINGADDRESSDIR)) <> "shippingAddressView.xsl")
        JR.rput(this, :NEWTAXADDRESSXSL, JR.str(JR.get(this, :SHIPPINGADDRESSDIR)) <> "newTaxAddressView.xsl")
        JR.rput(this, :EDITTAXADDRESSXSL, JR.str(JR.get(this, :SHIPPINGADDRESSDIR)) <> "editTaxAddressView.xsl")
        JR.rput(this, :SHIPPINGMETHODSXSL, JR.str(JR.get(this, :SHIPPINGDIR)) <> "shippingMethods.xsl")
        JR.rput(this, :ORDERCUSTOMEREMAILVIEWXSL, JR.str(JR.get(this, :ORDEREMAILDIR)) <> "orderCustomerEmailView.xsl")
        JR.rput(this, :ORDERMANAGEREMAILVIEWXSL, JR.str(JR.get(this, :ORDEREMAILDIR)) <> "orderManagerEmailView.xsl")
        JR.rput(this, :EDITCUSTOMERXSL, JR.str(JR.get(this, :USERDIR)) <> "editCustomerInputForm.xsl")
        JR.rput(this, :ORDERHISTORYXSL, JR.str(JR.get(this, :ORDERHISTORYDIR)) <> "orderHistory.xsl")
        JR.rput(this, :PAYMENTVIEWXSL, JR.str(JR.get(this, :PAYMENTDIR)) <> "paymentView.xsl")
        JR.rput(this, :SUMMARYXSL, JR.str(JR.get(this, :ITEMDIR)) <> "summary/summary.xsl")
        JR.rput(this, :PAYMENTGATEWAYOPTIONSXSL, JR.str(JR.get(this, :PAYMENTDIR)) <> "paymentGatewayOptions.xsl")
        JR.rput(this, :MAKEPAYMENTVIEWXSL, JR.str(JR.get(this, :PAYMENTDIR)) <> "invoice/" <> "makePayment.xsl")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    BasicViewData.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end


