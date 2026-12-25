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

defmodule TransformInfoHttpStoreNoManipulation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfoHttpStore
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setObjectConfigFile), do: String
  def jparam_type(:jm_setObjectConfig), do: String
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


  def jnew(p_propertiesHashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoHttpStore.jinit(this, p_propertiesHashMap, p_pageContext)
        TransformInfoHttpStoreNoManipulation.jinitfields(this)
    end)
  end


  def jm_setObjectConfigFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setObjectConfigFileName, [p_value])
        JR.call(this, :jm_setObjectConfigInterface, [JR.call(TransformInfoObjectConfigNoManipulationFactory.jm_getInstance(), :jm_getInstance, [this, JR.call(this, :jm_getObjectConfigFilePath, [])])])
    end)
  end

  def jm_setObjectConfigFile(this, a1), do: JR.scall(TransformInfoHttpStore, :jm_setObjectConfigFile, [this, a1])


  def jm_setObjectConfig(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", "Should not set from config")})
    end)
  end

  def jm_setObjectConfig(this, a1), do: JR.scall(TransformInfoHttpStore, :jm_setObjectConfig, [this, a1])
end


