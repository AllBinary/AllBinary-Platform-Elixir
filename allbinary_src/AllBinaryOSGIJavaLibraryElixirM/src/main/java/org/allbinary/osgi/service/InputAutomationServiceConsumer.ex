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
# package org.allbinary.osgi.service

defmodule InputAutomationServiceConsumer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBundleContext), do: BundleContext
  def jparam_type(:jm_setRegistryName), do: String
  def jparam_type(:jm_setOsgiServiceVisitorInterface), do: OSGIServiceVisitorInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :osgiServiceUtil, nil)
    JR.put(this, :registryName, nil)
    JR.put(this, :bundleContext, nil)
    JR.put(this, :osgiServiceVisitorInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :osgiServiceUtil, OSGIServiceUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_registryName, p_bundleContext, p_osgiServiceVisitorInterface) when (is_binary(p_registryName) or is_nil(p_registryName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_registryName, p_bundleContext, p_osgiServiceVisitorInterface)
    this
  end

  def jinit(this, p_registryName, p_bundleContext, p_osgiServiceVisitorInterface) when (is_binary(p_registryName) or is_nil(p_registryName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setRegistryName, [p_registryName])
        JR.call(this, :jm_setBundleContext, [p_bundleContext])
        JR.call(this, :jm_setOsgiServiceVisitorInterface, [p_osgiServiceVisitorInterface])
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        l_vector = JR.call(JR.get(this, :osgiServiceUtil), :jm_getServicesObjectVector, [JR.call(this, :jm_getBundleContext, []), __MODULE__.jm_getServiceReferences(this)])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing " <> JR.str(JR.call(l_vector, :jm_size, [])) <> " Services", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        l_size = JR.call(l_vector, :jm_size, [])
        JR.lset(f, :osgiServiceInterface, nil)
        (jloop_n68796 = fn jloop_n68796, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :osgiServiceInterface, JR.call(l_vector, :jm_get, [l_index]))
            if !JR.call(JR.implicit(this, __MODULE__, :jm_getOsgiServiceVisitorInterface, []), :jm_visit, [JR.lget(f, :osgiServiceInterface)]) do
                throw({:jexception, JR.exception("Exception", "Unable to process service: " <> JR.str(JR.lget(f, :osgiServiceInterface)))})
            end
            jloop_n68796.(jloop_n68796, JR.int32(l_index + 1))
          end
        end
        jloop_n68796.(jloop_n68796, 0))
    end)
  end


  def jm_getServiceReferences(this) do
    _ = this
    JR.call(JR.call(this, :jm_getBundleContext, []), :jm_getServiceReferences, [JR.call(this, :jm_getRegistryName, []), nil])
  end


  def jm_getBundleContext(this) do
    _ = this
    JR.get(this, :bundleContext)
  end


  def jm_setBundleContext(this, p_aBundleContext) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :bundleContext, p_aBundleContext)
    end)
  end


  def jm_getRegistryName(this) do
    _ = this
    JR.get(this, :registryName)
  end


  def jm_setRegistryName(this, p_registryName) when (is_binary(p_registryName) or is_nil(p_registryName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :registryName, p_registryName)
    end)
  end


  def jm_getOsgiServiceVisitorInterface(this) do
    _ = this
    JR.get(this, :osgiServiceVisitorInterface)
  end


  def jm_setOsgiServiceVisitorInterface(this, p_osgiServiceVisitorInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :osgiServiceVisitorInterface, p_osgiServiceVisitorInterface)
    end)
  end
end


