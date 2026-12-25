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

defmodule PaymentGatewayPrimaryKey do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Serializable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(:jm_setName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :storeName, nil)
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_storeName, p_gatewayName) when (is_binary(p_storeName) or is_nil(p_storeName)) and (is_binary(p_gatewayName) or is_nil(p_gatewayName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeName, p_gatewayName)
    this
  end

  def jinit(this, p_storeName, p_gatewayName) when (is_binary(p_storeName) or is_nil(p_storeName)) and (is_binary(p_gatewayName) or is_nil(p_gatewayName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setStoreName, [p_storeName])
        JR.call(this, :jm_setName, [p_gatewayName])
    end)
  end


  def jm_getStoreName(this) do
    _ = this
    JR.get(this, :storeName)
  end


  def jm_setStoreName(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeName, p_storeName)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call("PaymentGatewayPrimaryKey", :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.call("StoreFront", :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" ="])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getStoreName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call("PaymentGateway", :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, ["="])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getName, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


