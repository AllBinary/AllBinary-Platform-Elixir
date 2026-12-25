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
# package org.allbinary.logic.visual.transform

defmodule BasicTransformerInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CompositeTransformInfoInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInputStream), do: J.InputStream
  def jparam_type(:jm_setURIResolver), do: URIResolver
  def jparam_type(:jm_translate), do: String
  def jparam_type(_), do: nil



  def jm_setInputStream(this, p_inputStream) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setInputStream")})
    end)
  end


  def jm_setURIResolver(this, p_uriResolver) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setURIResolver")})
    end)
  end


  def jm_getStreamSource(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getStreamSource")})
    end)
  end


  def jm_getInputStream(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInputStream")})
    end)
  end


  def jm_getURIResolver(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getURIResolver")})
    end)
  end


  def jm_translate(this, p_xmlDocumentStr) when (is_binary(p_xmlDocumentStr) or is_nil(p_xmlDocumentStr)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "translate")})
    end)
  end
end


