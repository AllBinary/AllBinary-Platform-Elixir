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
# package org.allbinary.data.tree.dom

defmodule AbXslHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AbXslHelper.jnew()) end)
    end)
    nil
  end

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbXslHelper.jstatic_instance()
  end


  def jm_translate(this, p_xsltFilePath, p_xmlFilePath) when (is_binary(p_xsltFilePath) or is_nil(p_xsltFilePath)) and (is_binary(p_xmlFilePath) or is_nil(p_xmlFilePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_outputStream = J.ByteArrayOutputStream.jnew()
            throw({:jreturn, JR.call(JR.call(XslHelper.jm_getInstance(), :jm_translate, [StreamSource.jnew(p_xsltFilePath), StreamSource.jnew(p_xmlFilePath), StreamResult.jnew(l_outputStream)]), :jm_toString, [])})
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

  def jm_translate(this, p_xslFile, p_xmlFile) do
    cond do
      JR.instance_of(p_xslFile, AbFile) and JR.instance_of(p_xmlFile, AbFile) -> jm_translate__LAbFile_2LAbFile_2(this, p_xslFile, p_xmlFile)
      true -> jm_translate__LAbPath_2LAbPath_2(this, p_xslFile, p_xmlFile)
    end
  end

  # Java overload translate(AbPath xslPath, AbPath xmlPath) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_translate__LAbFile_2LAbFile_2(this, p_xslFile, p_xmlFile) do
    _ = this
    JR.call(this, :jm_translate, [JR.call(p_xslFile, :jm_getAbsolutePath, []), JR.call(p_xmlFile, :jm_getAbsolutePath, [])])
  end

  def jm_translate__LAbPath_2LAbPath_2(this, p_xslPath, p_xmlPath) do
    _ = this
    JR.call(this, :jm_translate, [JR.call(p_xslPath, :jm_getPath, []), JR.call(p_xmlPath, :jm_getPath, [])])
  end

  def jm_translate__LString_2LString_2(this, p_xsltFilePath, p_xmlFilePath) when (is_binary(p_xsltFilePath) or is_nil(p_xsltFilePath)) and (is_binary(p_xmlFilePath) or is_nil(p_xmlFilePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_outputStream = J.ByteArrayOutputStream.jnew()
            throw({:jreturn, JR.call(JR.call(XslHelper.jm_getInstance(), :jm_translate, [StreamSource.jnew(p_xsltFilePath), StreamSource.jnew(p_xmlFilePath), StreamResult.jnew(l_outputStream)]), :jm_toString, [])})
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


