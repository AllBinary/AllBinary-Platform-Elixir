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
# package org.allbinary.logic.java.proxy

defmodule InterfaceCastProxy do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [InvocationHandler]
  def jstatic_method?(:jm_newInstance, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :anyType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_anyType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType)
    this
  end

  def jinit(this, p_anyType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :anyType, p_anyType)
    end)
  end


  def jm_newInstance(p_anyType) do
    Proxy.jm_newProxyInstance(JR.call(JR.class_name(p_anyType), :jm_getClassLoader, []), JR.call(JR.class_name(p_anyType), :jm_getInterfaces, []), InterfaceCastProxy.jnew(p_anyType))
  end


  def jm_invoke(this, p_proxyObject, p_proxyMethod, p_proxyArgs) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_methodName = JR.call(p_proxyMethod, :jm_getName, [])
        l_realMethod = JR.call(JR.class_name(JR.get(this, :anyType)), :jm_getMethod, [l_methodName, JR.call(p_proxyMethod, :jm_getParameterTypes, [])])
        if !JR.call(l_realMethod, :jm_isAccessible, []) do
            JR.call(l_realMethod, :jm_setAccessible, [true])
        end
        throw({:jreturn, JR.call(p_proxyMethod, :jm_invoke, [JR.get(this, :anyType), p_proxyArgs])})
    end)
  end
end


