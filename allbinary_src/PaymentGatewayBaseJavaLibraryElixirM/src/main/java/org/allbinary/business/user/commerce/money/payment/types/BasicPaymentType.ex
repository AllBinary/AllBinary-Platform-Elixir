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
# package org.allbinary.business.user.commerce.money.payment.types

defmodule BasicPaymentType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :value, nil)
    JR.put(this, :paymentGatewayInterfaceFactoryInterface, nil)
    JR.put(this, :paymentGatewayDomNodeFactoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_paymentMethod) when (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_paymentMethod)
    this
  end

  def jinit(this, p_paymentMethod) when (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_init(this, p_paymentMethod)
    end)
  end


  def jnew(p_paymentMethod, p_paymentGatewayInterfaceFactoryInterface, p_paymentGatewayDomNodeFactoryInterface) when (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_paymentMethod, p_paymentGatewayInterfaceFactoryInterface, p_paymentGatewayDomNodeFactoryInterface)
    this
  end

  def jinit(this, p_paymentMethod, p_paymentGatewayInterfaceFactoryInterface, p_paymentGatewayDomNodeFactoryInterface) when (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_init(this, p_paymentMethod)
        JR.rput(this, :paymentGatewayInterfaceFactoryInterface, p_paymentGatewayInterfaceFactoryInterface)
        JR.rput(this, :paymentGatewayDomNodeFactoryInterface, p_paymentGatewayDomNodeFactoryInterface)
    end)
  end


  def jm_init(this, p_paymentMethod) when (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_UNDERSCORE = "_"
        JR.call(l_hashMap, :jm_put, [JR.get(CommonSeps.jm_getInstance(), :SPACE), l_UNDERSCORE])
        JR.call(l_hashMap, :jm_put, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP), l_UNDERSCORE])
        JR.call(l_hashMap, :jm_put, ["-", l_UNDERSCORE])
        l_replace = Replace.jnew(l_hashMap)
        JR.rput(this, :name, JR.call(l_replace, :jm_all, [p_paymentMethod]))
        JR.rput(this, :value, p_paymentMethod)
        JR.call(BasicPaymentTypeUtil.jm_getInstance(), :jm_add, [this])
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getValue(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_getPaymentGatewayInterfaceFactoryInterface(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :paymentGatewayInterfaceFactoryInterface) == nil) do
            throw({:jexception, JR.exception("Exception", "PaymentGatewayInterfaceFactoryInterface is Null")})
        end
        throw({:jreturn, JR.get(this, :paymentGatewayInterfaceFactoryInterface)})
    end)
  end


  def jm_getPaymentGatewayDomNodeFactoryInterface(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :paymentGatewayDomNodeFactoryInterface) == nil) do
            throw({:jexception, JR.exception("Exception", "PaymentGatewayDomNodeFactoryInterface is Null")})
        end
        throw({:jreturn, JR.get(this, :paymentGatewayDomNodeFactoryInterface)})
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.call(this, :jm_getName, [])
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_add, [JR.get(this, :name)])
        JR.call(l_vector, :jm_add, [JR.get(this, :value)])
        throw({:jreturn, l_vector})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, []), JR.get(this, :name)])
        JR.call(l_hashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_VALUE(), :jm_toString, []), JR.get(this, :value)])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.get(this, :name)
  end
end


