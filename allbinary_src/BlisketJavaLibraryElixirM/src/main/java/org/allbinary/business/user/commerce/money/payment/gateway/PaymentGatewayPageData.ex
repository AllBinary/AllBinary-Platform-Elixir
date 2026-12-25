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
# package org.allbinary.business.user.commerce.money.payment.gateway

defmodule PaymentGatewayPageData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_EXTENSION(), do: ".jsp"
  def jstatic_set_EXTENSION(value), do: JR.static_put(__MODULE__, :EXTENSION, value)
def jstatic_NAME(), do: JR.static_get(__MODULE__, :NAME, fn -> nil end)
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_FORWARDMAKEPAYMENT(), do: "MakePayment.jsp"
  def jstatic_set_FORWARDMAKEPAYMENT(value), do: JR.static_put(__MODULE__, :FORWARDMAKEPAYMENT, value)
def jstatic_PAYMENTOPTIONS(), do: JR.static_get(__MODULE__, :PAYMENTOPTIONS, fn -> nil end)
  def jstatic_set_PAYMENTOPTIONS(value), do: JR.static_put(__MODULE__, :PAYMENTOPTIONS, value)
def jstatic_STARTCHECKOUT(), do: JR.static_get(__MODULE__, :STARTCHECKOUT, fn -> nil end)
  def jstatic_set_STARTCHECKOUT(value), do: JR.static_put(__MODULE__, :STARTCHECKOUT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NAME, fn -> jstatic_set_NAME(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :PAYMENTOPTIONS, fn -> jstatic_set_PAYMENTOPTIONS("PaymentOptions" <> JR.str(PaymentGatewayPageData.jstatic_EXTENSION())) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :STARTCHECKOUT, fn -> jstatic_set_STARTCHECKOUT("StartCheckout" <> JR.str(PaymentGatewayPageData.jstatic_EXTENSION())) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :MAKEPAYMENT, nil)
    JR.put(this, :CHECKOUT, nil)
    JR.put(this, :SHIPPING, nil)
    JR.put(this, :SHIPPINGADDRESS, nil)
    JR.put(this, :SHIPPINGADDRESSACTION, nil)
    JR.put(this, :BILLINGADDRESS, nil)
    JR.put(this, :PAYMENT, nil)
    JR.put(this, :AUTHORIZE, nil)
    JR.put(this, :FINISH, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_location, p_paymentMethod) when (is_binary(p_location) or is_nil(p_location)) and (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_location, p_paymentMethod)
    this
  end

  def jinit(this, p_location, p_paymentMethod) when (is_binary(p_location) or is_nil(p_location)) and (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_paymentMethodString = JR.str(PaymentGatewayPageData.jstatic_NAME()) <> JR.str(p_paymentMethod)
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [p_location])
        JR.call(l_stringBuffer, :jm_append, ["MakePayment"])
        JR.call(l_stringBuffer, :jm_append, [PaymentGatewayPageData.jstatic_EXTENSION()])
        JR.rput(this, :MAKEPAYMENT, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [l_paymentMethodString])
        JR.call(l_stringBuffer, :jm_append, ["Checkout"])
        JR.call(l_stringBuffer, :jm_append, [PaymentGatewayPageData.jstatic_EXTENSION()])
        JR.rput(this, :CHECKOUT, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [l_paymentMethodString])
        JR.call(l_stringBuffer, :jm_append, ["Shipping"])
        JR.call(l_stringBuffer, :jm_append, [PaymentGatewayPageData.jstatic_EXTENSION()])
        JR.rput(this, :SHIPPING, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [l_paymentMethodString])
        JR.call(l_stringBuffer, :jm_append, ["ShippingAddress"])
        JR.call(l_stringBuffer, :jm_append, [PaymentGatewayPageData.jstatic_EXTENSION()])
        JR.rput(this, :SHIPPINGADDRESS, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [l_paymentMethodString])
        JR.call(l_stringBuffer, :jm_append, ["ShippingAddressAction"])
        JR.call(l_stringBuffer, :jm_append, [PaymentGatewayPageData.jstatic_EXTENSION()])
        JR.rput(this, :SHIPPINGADDRESSACTION, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [l_paymentMethodString])
        JR.call(l_stringBuffer, :jm_append, ["BillingAddress"])
        JR.call(l_stringBuffer, :jm_append, [PaymentGatewayPageData.jstatic_EXTENSION()])
        JR.rput(this, :BILLINGADDRESS, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [l_paymentMethodString])
        JR.call(l_stringBuffer, :jm_append, ["Payment"])
        JR.call(l_stringBuffer, :jm_append, [PaymentGatewayPageData.jstatic_EXTENSION()])
        JR.rput(this, :PAYMENT, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [l_paymentMethodString])
        JR.call(l_stringBuffer, :jm_append, ["Authorize"])
        JR.call(l_stringBuffer, :jm_append, [PaymentGatewayPageData.jstatic_EXTENSION()])
        JR.rput(this, :AUTHORIZE, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [l_paymentMethodString])
        JR.call(l_stringBuffer, :jm_append, ["PaymentFinish"])
        JR.call(l_stringBuffer, :jm_append, [PaymentGatewayPageData.jstatic_EXTENSION()])
        JR.rput(this, :FINISH, JR.call(l_stringBuffer, :jm_toString, []))
    end)
  end
end


