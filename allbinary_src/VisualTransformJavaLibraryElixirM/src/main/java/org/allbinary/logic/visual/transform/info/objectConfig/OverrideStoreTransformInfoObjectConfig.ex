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
# package org.allbinary.logic.visual.transform.info.objectConfig

defmodule OverrideStoreTransformInfoObjectConfig do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GenericStoreTransformInfoObjectConfig
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_generate), do: Document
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


  def jnew(p_abeClientInformation, p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_transformInfoInterface)
    this
  end

  def jinit(this, p_abeClientInformation, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GenericStoreTransformInfoObjectConfig.jinit(this, p_abeClientInformation, p_transformInfoInterface)
        OverrideStoreTransformInfoObjectConfig.jinitfields(this)
    end)
  end


  def jnew(p_abeClientInformation, p_transformInfoInterface, p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_transformInfoInterface, p_document)
    this
  end

  def jinit(this, p_abeClientInformation, p_transformInfoInterface, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GenericStoreTransformInfoObjectConfig.jinit(this, p_abeClientInformation, p_transformInfoInterface, p_document)
        OverrideStoreTransformInfoObjectConfig.jinitfields(this)
        JR.call(this, :jm_setDocument, [JR.call(this, :jm_generate, [JR.call(this, :jm_toXmlDoc, [])])])
    end)
  end


  def jnew(p_abeClientInformation, p_transformInfoInterface, p_name, p_type) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_transformInfoInterface, p_name, p_type)
    this
  end

  def jinit(this, p_abeClientInformation, p_transformInfoInterface, p_name, p_type) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GenericStoreTransformInfoObjectConfig.jinit(this, p_abeClientInformation, p_transformInfoInterface, p_name, p_type)
        OverrideStoreTransformInfoObjectConfig.jinitfields(this)
        JR.call(this, :jm_setDocument, [JR.call(this, :jm_generate, [JR.call(this, :jm_toXmlDoc, [])])])
    end)
  end


  def jm_generate(this, p_objectConfigDocument) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_newObjectConfigDocument = JR.scall(GenericStoreTransformInfoObjectConfig, :jm_generate, [this, p_objectConfigDocument])
        throw({:jreturn, l_newObjectConfigDocument})
    end)
  end
end


