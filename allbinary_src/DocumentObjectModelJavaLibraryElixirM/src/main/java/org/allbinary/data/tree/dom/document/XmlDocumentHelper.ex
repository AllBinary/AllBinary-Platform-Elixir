# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

defmodule XmlDocumentHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_toString, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_format), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(XmlDocumentHelper.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :INDENT_NUMBER, nil)
    JR.put(this, :indent, 0)
    JR.put(this, :ignoreDeclaration, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :INDENT_NUMBER, "indent-number")
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    XmlDocumentHelper.jstatic_instance()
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
        JR.call(this, :jm_init, [4, true])
    end)
  end


  def jm_init(this, p_indent, p_ignoreDeclaration) when is_integer(p_indent) and is_boolean(p_ignoreDeclaration) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :indent, p_indent)
        JR.put(this, :ignoreDeclaration, p_ignoreDeclaration)
    end)
  end


  def jm_createTransformer(this, p_indent, p_ignoreDeclaration) when is_integer(p_indent) and is_boolean(p_ignoreDeclaration) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_booleanFactory = BooleanFactory.jm_getInstance()
        l_transformerFactory = JR.call(XslHelper.jm_getInstance(), :jm_newTransformerFactory, [])
        try do
            JR.call(l_transformerFactory, :jm_setAttribute, [JR.get(this, :INDENT_NUMBER), p_indent])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "IllegalArgumentException", J.IllegalArgumentException) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
        l_transformer = JR.call(l_transformerFactory, :jm_newTransformer, [])
        JR.call(l_transformer, :jm_setOutputProperty, [OutputKeys.jstatic_ENCODING(), JR.get(CharacterSetData.jm_getInstance(), :UTF_8)])
        JR.call(l_transformer, :jm_setOutputProperty, [OutputKeys.jstatic_OMIT_XML_DECLARATION(), (if p_ignoreDeclaration, do: JR.get(l_booleanFactory, :YES), else: JR.get(l_booleanFactory, :NO))])
        JR.call(l_transformer, :jm_setOutputProperty, [OutputKeys.jstatic_INDENT(), JR.get(l_booleanFactory, :YES)])
        throw({:jreturn, l_transformer})
    end)
  end


  def jm_createTransformer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :currentIndent, 0)
        JR.lset(f, :currentIgnoreDeclaration, false)
        JR.synchronized(this, fn ->
            JR.lset(f, :currentIndent, JR.get(this, :indent))
            JR.lset(f, :currentIgnoreDeclaration, JR.get(this, :ignoreDeclaration))
        end)
        throw({:jreturn, __MODULE__.jm_createTransformer(this, JR.lget(f, :currentIndent), JR.lget(f, :currentIgnoreDeclaration))})
    end)
  end


  def jm_format(this, p_xmlString) when (is_binary(p_xmlString) or is_nil(p_xmlString)) do
    _ = this
    JR.call(this, :jm_formatWithTransformer, [p_xmlString, JR.call(this, :jm_createTransformer, [])])
  end


  def jm_formatWithTransformer(this, p_xmlString, p_transformer) when (is_binary(p_xmlString) or is_nil(p_xmlString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_src = InputSource.jnew(StringReader.jnew(p_xmlString))
        l_document = JR.call(JR.call(DocumentBuilderFactory.jm_newInstance(), :jm_newDocumentBuilder, []), :jm_parse, [l_src])
        l_out = J.StringWriter.jnew()
        JR.call(p_transformer, :jm_transform, [DOMSource.jnew(l_document), StreamResult.jnew(l_out)])
        throw({:jreturn, JR.call(l_out, :jm_toString, [])})
    end)
  end


  def jm_toString(p_document) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            l_domSource = DOMSource.jnew(p_document)
            l_byteArrayOutputStream = J.ByteArrayOutputStream.jnew()
            l_streamResult = StreamResult.jnew(l_byteArrayOutputStream)
            l_copyTransformerFactory = JR.call(XslHelper.jm_getInstance(), :jm_newTransformerFactory, [])
            l_copyTransformer = JR.call(l_copyTransformerFactory, :jm_newTransformer, [])
            JR.call(l_copyTransformer, :jm_transform, [l_domSource, l_streamResult])
            throw({:jreturn, JR.call(l_byteArrayOutputStream, :jm_toString, [])})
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


