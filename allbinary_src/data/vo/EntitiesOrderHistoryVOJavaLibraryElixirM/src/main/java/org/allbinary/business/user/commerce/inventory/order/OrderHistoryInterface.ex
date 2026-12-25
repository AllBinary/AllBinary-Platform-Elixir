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
# package org.allbinary.business.user.commerce.inventory.order

defmodule OrderHistoryInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setDefaultShippingAddress), do: StreetAddress
  def jparam_type(:jm_setBillingAddress), do: StreetAddress
  def jparam_type(:jm_setPaymentInfo), do: Payment
  def jparam_type(:jm_setShipDate), do: String
  def jparam_type(:jm_setOrderDate), do: String
  def jparam_type(:jm_setTransDate), do: String
  def jparam_type(:jm_setCancelDate), do: String
  def jparam_type(:jm_setStatus), do: String
  def jparam_type(:jm_setSubTotal), do: Money
  def jparam_type(:jm_setShippingCost), do: Money
  def jparam_type(:jm_setTaxes), do: Money
  def jparam_type(:jm_setTotal), do: Money
  def jparam_type(_), do: nil



  def jm_setUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setUserName")})
    end)
  end


  def jm_setDefaultShippingAddress(this, p_shippingAddress) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setDefaultShippingAddress")})
    end)
  end


  def jm_setBillingAddress(this, p_billingAddress) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setBillingAddress")})
    end)
  end


  def jm_setPaymentInfo(this, p_payment) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setPaymentInfo")})
    end)
  end


  def jm_setShipDate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setShipDate")})
    end)
  end


  def jm_setOrderDate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setOrderDate")})
    end)
  end


  def jm_setTransDate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTransDate")})
    end)
  end


  def jm_setCancelDate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setCancelDate")})
    end)
  end


  def jm_setStatus(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setStatus")})
    end)
  end


  def jm_setSubTotal(this, p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setSubTotal")})
    end)
  end


  def jm_setShippingCost(this, p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setShippingCost")})
    end)
  end


  def jm_setTaxes(this, p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTaxes")})
    end)
  end


  def jm_setTotal(this, p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTotal")})
    end)
  end


  def jm_getUserName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getUserName")})
    end)
  end


  def jm_getShippingAddress(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getShippingAddress")})
    end)
  end


  def jm_getBillingAddress(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getBillingAddress")})
    end)
  end


  def jm_getPaymentInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getPaymentInfo")})
    end)
  end


  def jm_getShipDate(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getShipDate")})
    end)
  end


  def jm_getOrderDate(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getOrderDate")})
    end)
  end


  def jm_getTransDate(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTransDate")})
    end)
  end


  def jm_getCancelDate(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCancelDate")})
    end)
  end


  def jm_getStatus(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getStatus")})
    end)
  end


  def jm_getSubTotal(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getSubTotal")})
    end)
  end


  def jm_getShippingCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getShippingCost")})
    end)
  end


  def jm_getTaxes(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTaxes")})
    end)
  end


  def jm_getTotal(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTotal")})
    end)
  end


  def jm_getPaymentMethod(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getPaymentMethod")})
    end)
  end
end


