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
# package org.allbinary.data.tables.user.commerce.inventory.order

defmodule OrderItemsEntityInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BasicDataTableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isEverythingShipped), do: String
  def jparam_type(:jm_getBasketReview), do: String
  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(_), do: nil



  def jm_setStatus(this, p_orderId, p_groupId, p_status) when (is_binary(p_orderId) or is_nil(p_orderId)) and (is_binary(p_groupId) or is_nil(p_groupId)) and (is_binary(p_status) or is_nil(p_status)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setStatus")})
    end)
  end


  def jm_isEverythingShipped(this, p_orderId) when (is_binary(p_orderId) or is_nil(p_orderId)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isEverythingShipped")})
    end)
  end


  def jm_getBasketReview(this, p_orderId) when (is_binary(p_orderId) or is_nil(p_orderId)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getBasketReview")})
    end)
  end


  def jm_insert(this, p_userName, p_order) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "insert")})
    end)
  end


  def jm_insert(this, p_values) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "insert")})
    end)
  end
end


