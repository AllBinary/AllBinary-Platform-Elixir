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
# package org.allbinary.business.user.commerce.inventory.basket

defmodule BasketInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_removeItem), do: String
  def jparam_type(:jm_getNumberOf), do: String
  def jparam_type(_), do: nil



  def jm_addItem(this, p_id, p_num) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_num) or is_nil(p_num)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "addItem")})
    end)
  end


  def jm_removeItem(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "removeItem")})
    end)
  end


  def jm_adjustItem(this, p_id, p_num) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_num) or is_nil(p_num)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "adjustItem")})
    end)
  end


  def jm_getTotalWeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTotalWeight")})
    end)
  end


  def jm_getNumberOfItems(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getNumberOfItems")})
    end)
  end


  def jm_getIds(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getIds")})
    end)
  end


  def jm_getItems(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getItems")})
    end)
  end


  def jm_getNumberOf(this, p_product) when (is_binary(p_product) or is_nil(p_product)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getNumberOf")})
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
end


