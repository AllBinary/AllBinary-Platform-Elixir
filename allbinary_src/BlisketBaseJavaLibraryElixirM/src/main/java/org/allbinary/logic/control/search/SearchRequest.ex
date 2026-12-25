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
# package org.allbinary.logic.control.search

defmodule SearchRequest do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbContext
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setStoreFront), do: StoreFrontInterface
  def jparam_type(:jm_setParams), do: SearchParams
  def jparam_type(:jm_setXslFile), do: String
  def jparam_type(:jm_setFileBaseName), do: String
  def jparam_type(:jm_setContentType), do: String
  def jparam_type(:jm_getFileBaseNameNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :xslFile, nil)
    JR.put(this, :pageName, nil)
    JR.put(this, :contentType, nil)
    JR.put(this, :searchParams, nil)
    JR.put(this, :storeFront, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_storeFront, p_searchParams, p_xslFile, p_contentType, p_propertiesHashMap, p_pageContext) when (is_binary(p_xslFile) or is_nil(p_xslFile)) and (is_binary(p_contentType) or is_nil(p_contentType)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeFront, p_searchParams, p_xslFile, p_contentType, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_storeFront, p_searchParams, p_xslFile, p_contentType, p_propertiesHashMap, p_pageContext) when (is_binary(p_xslFile) or is_nil(p_xslFile)) and (is_binary(p_contentType) or is_nil(p_contentType)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbContext.jinit(this, p_propertiesHashMap, p_pageContext)
        SearchRequest.jinitfields(this)
        JR.rput(this, :storeFront, p_storeFront)
        JR.rput(this, :searchParams, p_searchParams)
        JR.rput(this, :xslFile, p_xslFile)
        JR.rput(this, :pageName, JR.get(this, :pageName))
        JR.rput(this, :contentType, p_contentType)
    end)
  end


  def jm_setStoreFront(this, p_storeFront) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeFront, p_storeFront)
    end)
  end


  def jm_setParams(this, p_searchParams) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :searchParams, p_searchParams)
    end)
  end


  def jm_setXslFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :xslFile, p_value)
    end)
  end

  def jm_setXslFile(this, a1), do: JR.scall(AbContext, :jm_setXslFile, [this, a1])


  def jm_setFileBaseName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pageName, p_value)
    end)
  end

  def jm_setFileBaseName(this, a1), do: JR.scall(AbContext, :jm_setFileBaseName, [this, a1])


  def jm_setContentType(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :contentType, p_value)
    end)
  end

  def jm_setContentType(this, a1), do: JR.scall(AbContext, :jm_setContentType, [this, a1])


  def jm_getStoreFront(this) do
    _ = this
    JR.get(this, :storeFront)
  end


  def jm_getParams(this) do
    _ = this
    JR.get(this, :searchParams)
  end


  def jm_getXslFile(this) do
    _ = this
    JR.get(this, :xslFile)
  end


  def jm_getFileBaseName(this) do
    _ = this
    JR.get(this, :pageName)
  end


  def jm_getContentType(this) do
    _ = this
    JR.get(this, :contentType)
  end


  def jm_getFileBaseNameNode(this, p_document) do
    _ = this
    ModDomHelper.jm_createNameValueNodes(p_document, SearchData.jstatic_FILENAME(), JR.call(this, :jm_getFileBaseName, []))
  end
end


