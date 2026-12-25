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
# package org.allbinary.data.tree.dom.document

defmodule DomDocumentHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_init, 0), do: true
  def jstatic_method?(:jm_create, 0), do: true
  def jstatic_method?(:jm_create, 1), do: true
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


  def jm_init() do
    JR.method(fn ->
      _ = nil
        l_commonPhoneStrings = CommonPhoneStrings.jm_getInstance()
        J.System.jm_setProperty("jdk.xml.maxElementDepth", JR.get(l_commonPhoneStrings, :ZERO))
        J.System.jm_setProperty("jdk.xml.xpathExprOpLimit", JR.get(l_commonPhoneStrings, :ZERO))
        J.System.jm_setProperty("jdk.xml.xpathTotalOpLimit", JR.get(l_commonPhoneStrings, :ZERO))
        l_LIMIT = "500000"
        J.System.jm_setProperty("jdk.xml.maxGeneralEntitySizeLimit", l_LIMIT)
        J.System.jm_setProperty("jdk.xml.totalEntitySizeLimit", l_LIMIT)
    end)
  end


  def jm_create() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_factory = DocumentBuilderFactory.jm_newInstance()
            l_builder = JR.call(l_factory, :jm_newDocumentBuilder, [])
            l_document = JR.call(l_builder, :jm_newDocument, [])
            throw({:jreturn, l_document})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_create(p_xmlString) when (is_binary(p_xmlString) or is_nil(p_xmlString)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_factory = DocumentBuilderFactory.jm_newInstance()
            l_builder = JR.call(l_factory, :jm_newDocumentBuilder, [])
            l_document = JR.call(l_builder, :jm_parse, [StringBufferInputStream.jnew(p_xmlString)])
            throw({:jreturn, l_document})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_create(p_inputStream) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_factory = DocumentBuilderFactory.jm_newInstance()
            l_builder = JR.call(l_factory, :jm_newDocumentBuilder, [])
            l_document = JR.call(l_builder, :jm_parse, [p_inputStream])
            throw({:jreturn, l_document})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

end


