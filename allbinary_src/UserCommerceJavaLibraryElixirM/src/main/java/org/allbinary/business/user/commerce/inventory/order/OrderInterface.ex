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

defmodule OrderInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setShippingMethod), do: String
  def jparam_type(:jm_setPaymentMethod), do: String
  def jparam_type(:jm_setSpecial), do: String
  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(:jm_setUserComments), do: String
  def jparam_type(:jm_setUserCancelComments), do: String
  def jparam_type(:jm_setStoreComments), do: String
  def jparam_type(:jm_setStoreCancelComments), do: String
  def jparam_type(_), do: nil



  def jm_setShippingMethod(this, p_shippingType) when (is_binary(p_shippingType) or is_nil(p_shippingType)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setShippingMethod")})
    end)
  end


  def jm_setPaymentMethod(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setPaymentMethod")})
    end)
  end


  def jm_setSpecial(this, p_special) when (is_binary(p_special) or is_nil(p_special)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setSpecial")})
    end)
  end


  def jm_setStoreName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setStoreName")})
    end)
  end


  def jm_setUserComments(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setUserComments")})
    end)
  end


  def jm_setUserCancelComments(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setUserCancelComments")})
    end)
  end


  def jm_setStoreComments(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setStoreComments")})
    end)
  end


  def jm_setStoreCancelComments(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setStoreCancelComments")})
    end)
  end


  def jm_getBasket(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getBasket")})
    end)
  end


  def jm_getShippingMethod(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getShippingMethod")})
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


  def jm_getSpecial(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getSpecial")})
    end)
  end


  def jm_getId(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getId")})
    end)
  end


  def jm_getStoreName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getStoreName")})
    end)
  end


  def jm_getUserComments(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getUserComments")})
    end)
  end


  def jm_getUserCancelComments(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getUserCancelComments")})
    end)
  end


  def jm_getStoreComments(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getStoreComments")})
    end)
  end


  def jm_getStoreCancelComments(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getStoreCancelComments")})
    end)
  end
end


