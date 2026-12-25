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

defmodule TableSearchRequest do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setKeywords), do: String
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
    JR.put(this, :keywords, nil)
    JR.put(this, :searchParams, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_keywords, p_searchParams, p_xslFile, p_contentType) when (is_binary(p_keywords) or is_nil(p_keywords)) and (is_binary(p_xslFile) or is_nil(p_xslFile)) and (is_binary(p_contentType) or is_nil(p_contentType)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_keywords, p_searchParams, p_xslFile, p_contentType)
    this
  end

  def jinit(this, p_keywords, p_searchParams, p_xslFile, p_contentType) when (is_binary(p_keywords) or is_nil(p_keywords)) and (is_binary(p_xslFile) or is_nil(p_xslFile)) and (is_binary(p_contentType) or is_nil(p_contentType)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :keywords, p_keywords)
        JR.rput(this, :searchParams, p_searchParams)
        JR.rput(this, :xslFile, p_xslFile)
        JR.rput(this, :pageName, JR.get(this, :pageName))
        JR.rput(this, :contentType, p_contentType)
    end)
  end


  def jm_setKeywords(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :keywords, p_value)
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


  def jm_setFileBaseName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pageName, p_value)
    end)
  end


  def jm_setContentType(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :contentType, p_value)
    end)
  end


  def jm_getKeywords(this) do
    _ = this
    JR.get(this, :keywords)
  end


  def jm_getParams(this) do
    _ = this
    JR.get(this, :searchParams)
  end


  def jm_getXslFile(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_path = JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)) <> JR.str(JR.get(this, :xslFile))
        throw({:jreturn, l_path})
    end)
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


