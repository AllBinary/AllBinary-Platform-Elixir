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

defmodule OrderHistoryEntityInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BasicDataTableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getStoreOrders), do: StoreFrontInterface
  def jparam_type(:jm_getOrders), do: String
  def jparam_type(:jm_getOrder), do: String
  def jparam_type(_), do: nil



  def jm_insert(this, p_userName, p_order) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "insert")})
    end)
  end


  def jm_setStatus(this, p_orderId, p_status) when (is_binary(p_orderId) or is_nil(p_orderId)) and (is_binary(p_status) or is_nil(p_status)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setStatus")})
    end)
  end


  def jm_setPaymentMethod(this, p_orderId, p_status) when (is_binary(p_orderId) or is_nil(p_orderId)) and (is_binary(p_status) or is_nil(p_status)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setPaymentMethod")})
    end)
  end


  def jm_getStoreOrders(this, p_storeFrontInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getStoreOrders")})
    end)
  end


  def jm_getOrders(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getOrders")})
    end)
  end


  def jm_getOrders(this, p_status, p_fromDate, p_toDate) when (is_binary(p_status) or is_nil(p_status)) and (is_binary(p_fromDate) or is_nil(p_fromDate)) and (is_binary(p_toDate) or is_nil(p_toDate)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getOrders")})
    end)
  end


  def jm_getOrder(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getOrder")})
    end)
  end


  def jm_update(this, p_whereHashMap, p_orderHashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "update")})
    end)
  end
end


