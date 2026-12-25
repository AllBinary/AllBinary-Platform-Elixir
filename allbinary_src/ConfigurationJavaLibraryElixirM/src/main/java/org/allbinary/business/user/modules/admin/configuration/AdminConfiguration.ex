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
# package org.allbinary.business.user.modules.admin.configuration

defmodule AdminConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AdminConfigurationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFormData), do: J.HashMap
  def jparam_type(:jm_setContextConfigurationInterface), do: ContextConfigurationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :contextConfigurationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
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
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(this, :contextConfigurationInterface, JR.call(ContextConfigurationInterfaceFactory.jm_getInstance(), :jm_getInstance, [AdminConfigurationData.jstatic_CONTEXTNAME()]))
    end)
  end


  def jnew(p_request) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_request)
    this
  end

  def jinit(this, p_request) do
    cond do
      JR.instance_of(p_request, HttpServletRequest) -> jctor_N69583(this, p_request)
      true -> jctor_N69752(this, p_request)
    end
  end
  def jctors_1(), do: [{:jctor_N69583, [HttpServletRequest]}, {:jctor_N69752, [J.HashMap]}]


  def jctor_N69583(this, p_request) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_getFormData(this, JR.call(RequestParams.jnew(p_request), :jm_toHashMap, []))
    end)
  end

  def jctor_N69752(this, p_storeHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_getFormData(this, p_storeHashMap)
    end)
  end



  def jm_getFormData(this, p_storeHashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "getFormData"])
        JR.call(this, :jm_setContextConfigurationInterface, [ContextConfiguration.jnew(p_storeHashMap)])
    end)
  end


  def jm_write(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_contextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping.jnew(JR.call(this, :jm_getContextConfigurationInterface, []))
        l_cryptFileWriter = CryptFileWriter.jnew(JR.get(ContextConfigurationData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(ContextConfigurationData.jm_getInstance(), :ENCRYPTED_EXTENSION))
        JR.call(l_cryptFileWriter, :jm_write, [ContextConfigurationPathUtil.jm_getAbPath(AdminConfigurationData.jstatic_CONTEXTNAME()), JR.call(l_contextConfigurationDomDocumentMapping, :jm_toXmlDoc, [])])
    end)
  end


  def jm_getContextConfigurationInterface(this) do
    _ = this
    JR.get(this, :contextConfigurationInterface)
  end


  def jm_setContextConfigurationInterface(this, p_contextConfigurationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :contextConfigurationInterface, p_contextConfigurationInterface)
    end)
  end
end


