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
# package org.allbinary.osgi

defmodule OSGIActivatorUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_registerAsService, 3), do: true
  def jstatic_method?(:jm_registerAsService, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_registerAsService(p_bundleContext, p_anyType, p_serviceName) when (is_binary(p_serviceName) or is_nil(p_serviceName)) do
    JR.method(fn ->
      _ = nil
        OSGIActivatorUtil.jm_registerAsService(p_bundleContext, p_anyType, p_serviceName, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
    end)
  end


  def jm_registerAsService(p_bundleContext, p_anyType, p_serviceName, p_properties) when (is_binary(p_serviceName) or is_nil(p_serviceName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_serviceRegistration = JR.call(p_bundleContext, :jm_registerService, [p_serviceName, p_anyType, p_properties])
        JR.lset(f, :serviceReference, JR.call(l_serviceRegistration, :jm_getReference, []))
        JR.lset(f, :serviceReference, JR.call(p_bundleContext, :jm_getServiceReference, [p_serviceName]))
        if (JR.lget(f, :serviceReference) == JR.get(NullServiceReferenceFactory.jm_getInstance(), :NULL_SERVICE_REFERENCE)) do
            throw({:jexception, JR.exception("Exception", "No Such Service Reference")})
        end
    end)
  end
end


