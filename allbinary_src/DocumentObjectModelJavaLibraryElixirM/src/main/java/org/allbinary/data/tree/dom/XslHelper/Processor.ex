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
# package org.allbinary.data.tree.dom.XslHelper

defmodule Processor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_named, 2), do: true
  def jstatic_method?(:jm_loadFactory, 1), do: true
  def jstatic_method?(:jm_newQuiXsltFactory, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_QUIXSLT_FACTORY_PROPERTY(), do: "allbinary.xslt.quixslt.factory"
  def jstatic_set_QUIXSLT_FACTORY_PROPERTY(value), do: JR.static_put(__MODULE__, :QUIXSLT_FACTORY_PROPERTY, value)
def jstatic_GAE(), do: JR.static_get(__MODULE__, :GAE, fn -> nil end)
  def jstatic_set_GAE(value), do: JR.static_put(__MODULE__, :GAE, value)
def jstatic_JAXP(), do: JR.static_get(__MODULE__, :JAXP, fn -> nil end)
  def jstatic_set_JAXP(value), do: JR.static_put(__MODULE__, :JAXP, value)
def jstatic_JDK_XSLTC(), do: JR.static_get(__MODULE__, :JDK_XSLTC, fn -> nil end)
  def jstatic_set_JDK_XSLTC(value), do: JR.static_put(__MODULE__, :JDK_XSLTC, value)
def jstatic_SAXON(), do: JR.static_get(__MODULE__, :SAXON, fn -> nil end)
  def jstatic_set_SAXON(value), do: JR.static_put(__MODULE__, :SAXON, value)
def jstatic_XALAN(), do: JR.static_get(__MODULE__, :XALAN, fn -> nil end)
  def jstatic_set_XALAN(value), do: JR.static_put(__MODULE__, :XALAN, value)
def jstatic_QUIXSLT(), do: JR.static_get(__MODULE__, :QUIXSLT, fn -> nil end)
  def jstatic_set_QUIXSLT(value), do: JR.static_put(__MODULE__, :QUIXSLT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :GAE, fn -> jstatic_set_GAE(Processor.jm_named("GAE", "org.apache.xalan.processor.TransformerFactoryImpl")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :JAXP, fn -> jstatic_set_JAXP(Processor.jnew("JAXP", JR.class_ref(TransformerFactory, :jm_newInstance))) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :JDK_XSLTC, fn -> jstatic_set_JDK_XSLTC(Processor.jm_named("JDK_XSLTC", "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SAXON, fn -> jstatic_set_SAXON(Processor.jm_named("SAXON", "net.sf.saxon.TransformerFactoryImpl")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :XALAN, fn -> jstatic_set_XALAN(Processor.jm_named("XALAN", "org.apache.xalan.xsltc.trax.TransformerFactoryImpl")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :QUIXSLT, fn -> jstatic_set_QUIXSLT(Processor.jnew("QUIXSLT", JR.class_ref(Processor, :jm_newQuiXsltFactory))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :factory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_name, p_factory) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_factory)
    this
  end

  def jinit(this, p_name, p_factory) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :factory, p_factory)
    end)
  end


  def jm_named(p_name, p_factoryClass) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_factoryClass) or is_nil(p_factoryClass)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        throw({:jreturn, Processor.jnew(p_name, JR.lambda(fn [] -> Processor.jm_loadFactory(p_factoryClass) end))})
    end)
  end


  def jm_loadFactory(p_factoryClass) when (is_binary(p_factoryClass) or is_nil(p_factoryClass)) do
    JR.class_init(__MODULE__)
    TransformerFactory.jm_newInstance(p_factoryClass, JR.call(J.Thread.jm_currentThread(), :jm_getContextClassLoader, []))
  end


  def jm_newQuiXsltFactory() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_factoryClass = JR.call(J.System.jm_getProperty(Processor.jstatic_QUIXSLT_FACTORY_PROPERTY(), ""), :jm_trim, [])
        if (l_factoryClass == "") do
            throw({:jexception, TransformerFactoryConfigurationError.jnew("QuiXSLT requires a JAXP adapter on the classpath. Set " <> JR.str(Processor.jstatic_QUIXSLT_FACTORY_PROPERTY()) <> " to its TransformerFactory class name.")})
        end
        throw({:jreturn, Processor.jm_loadFactory(l_factoryClass)})
    end)
  end


  def jm_newTransformerFactory(this) do
    _ = this
    JR.call(JR.get(this, :factory), :jm_get, [])
  end


  def jm_toString(this) do
    _ = this
    JR.get(this, :name)
  end
end


