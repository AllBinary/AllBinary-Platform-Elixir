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
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

defmodule TransactionResultEntityInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BasicDataTableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getTransactionResultInterface), do: String
  def jparam_type(_), do: nil



  def jm_getTransactionResultInterface(this, p_orderNumber) when (is_binary(p_orderNumber) or is_nil(p_orderNumber)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTransactionResultInterface")})
    end)
  end


  def jm_remove(this, p_userName, p_orderNumber) when (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_orderNumber) or is_nil(p_orderNumber)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "remove")})
    end)
  end


  def jm_add(this, p_userName, p_orderNumber, p_resultInterface) when (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_orderNumber) or is_nil(p_orderNumber)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "add")})
    end)
  end
end


