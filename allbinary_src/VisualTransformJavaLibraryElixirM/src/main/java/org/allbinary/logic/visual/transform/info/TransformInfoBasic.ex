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
# package org.allbinary.logic.visual.transform.info

#Hack class should not exist
defmodule TransformInfoBasic do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbContext
  def jinterfaces(), do: [TransformInfoHttpInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_override), do: J.HashMap
  def jparam_type(:jm_setObjectConfigInterface), do: TransformInfoObjectConfigInterface
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(:jm_setObjectFile), do: String
  def jparam_type(:jm_setObject), do: JObject
  def jparam_type(:jm_setObjectConfigFile), do: String
  def jparam_type(:jm_setTemplateFile), do: String
  def jparam_type(:jm_setTemplate), do: String
  def jparam_type(:jm_setDataFile), do: String
  def jparam_type(:jm_setData), do: String
  def jparam_type(:jm_setImportUriPath), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :storeFrontInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_storeFrontInterface, p_propertiesHashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeFrontInterface, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_storeFrontInterface, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbContext.jinit(this, p_propertiesHashMap, p_pageContext)
        TransformInfoBasic.jinitfields(this)
        JR.rput(this, :storeFrontInterface, p_storeFrontInterface)
    end)
  end


  def jm_getStoreName(this) do
    _ = this
    JR.call(JR.get(this, :storeFrontInterface), :jm_getName, [])
  end


  def jm_log(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED)
  end


  def jm_override(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getName(this) do
    _ = this
    nil
  end


  def jm_getObjectFile(this) do
    _ = this
    nil
  end


  def jm_getObject(this) do
    _ = this
    nil
  end


  def jm_getObjectConfigInterface(this) do
    _ = this
    nil
  end


  def jm_setObjectConfigInterface(this, p_transformInfoObjectConfigInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getTemplateFilePath(this) do
    _ = this
    nil
  end


  def jm_getTemplateFile(this) do
    _ = this
    nil
  end


  def jm_getTemplate(this) do
    _ = this
    nil
  end


  def jm_getDataFilePath(this) do
    _ = this
    nil
  end


  def jm_getDataFile(this) do
    _ = this
    nil
  end


  def jm_getDataDocument(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_setName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setName(this, a1), do: JR.scall(AbContext, :jm_setName, [this, a1])


  def jm_setStoreName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setStoreName(this, a1), do: JR.scall(AbContext, :jm_setStoreName, [this, a1])


  def jm_setObjectFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setObjectFile(this, a1), do: JR.scall(AbContext, :jm_setObjectFile, [this, a1])


  def jm_setObject(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setObjectConfigFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setObjectConfigFile(this, a1), do: JR.scall(AbContext, :jm_setObjectConfigFile, [this, a1])


  def jm_setTemplateFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setTemplateFile(this, a1), do: JR.scall(AbContext, :jm_setTemplateFile, [this, a1])


  def jm_setTemplate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setTemplate(this, a1), do: JR.scall(AbContext, :jm_setTemplate, [this, a1])


  def jm_setDataFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setDataFile(this, a1), do: JR.scall(AbContext, :jm_setDataFile, [this, a1])


  def jm_setData(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setData(this, a1), do: JR.scall(AbContext, :jm_setData, [this, a1])


  def jm_setChild(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isChild(this) do
    _ = this
    true
  end


  def jm_getImportUriPath(this) do
    _ = this
    nil
  end


  def jm_setImportUriPath(this, p_importUriPath) when (is_binary(p_importUriPath) or is_nil(p_importUriPath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setImportUriPath(this, a1), do: JR.scall(AbContext, :jm_setImportUriPath, [this, a1])


  def jm_getKey(this) do
    _ = this
    nil
  end


  def jm_toVector(this) do
    _ = this
    nil
  end


  def jm_toHashMap(this) do
    _ = this
    nil
  end


  def jm_getWeblisketSession(this) do
    _ = this
    JR.scall(AbContext, :jm_getWeblisketSession, [this])
  end


  def jm_getPageContext(this) do
    _ = this
    JR.scall(AbContext, :jm_getPageContext, [this])
  end


  def jm_getPropertiesHashMap(this) do
    _ = this
    JR.scall(AbContext, :jm_getPropertiesHashMap, [this])
  end
end


