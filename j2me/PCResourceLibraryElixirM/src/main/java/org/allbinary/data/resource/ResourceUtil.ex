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
# package org.allbinary.data.resource

#J2SE - PC
defmodule ResourceUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setClassLoader), do: ClassLoader
  def jparam_type(:jm_getResourceAsStream), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ResourceUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :path, nil)
    JR.put(this, :ext, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :path, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :ext, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jm_getInstance() do
    ResourceUtil.jstatic_instance()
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


  def jm_setLoadingPaths(this, p_path, p_ext) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_ext) or is_nil(p_ext)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :path, p_path)
        JR.put(this, :ext, p_ext)
    end)
  end


  def jm_setClassLoader(this, p_classLoader) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getResourceAsStream(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :inputStream, JR.call(this, :jm_getResourceAsStreamAtStart, [p_resource, 2]))
        if (JR.lget(f, :inputStream) == nil) do
            JR.lset(f, :inputStream, JR.call(this, :jm_getResourceAsStreamAtStart, [p_resource, 1]))
            if (JR.lget(f, :inputStream) == nil) do
                throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Unable to obtain: "]), :jm_append, [p_resource]), :jm_toString, []))})
            end
        end
        throw({:jreturn, JR.lget(f, :inputStream)})
    end)
  end


  def jm_getResourceAsStreamAtStart(this, p_resource, p_startIndex) when (is_binary(p_resource) or is_nil(p_resource)) and is_integer(p_startIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inputStream = FileInputStream.jnew(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :path)]), :jm_append, [p_resource]), :jm_append, [JR.get(this, :ext)]), :jm_toString, []))
        if (l_inputStream != nil) do
            l_byteArray = JR.anew(JR.call(l_inputStream, :jm_available, []), 0, "B")
            JR.call(StreamUtil.jm_getInstance(), :jm_getByteArray, [l_inputStream, J.ByteArrayOutputStream.jnew(), l_byteArray])
            throw({:jreturn, ByteArrayInputStream.jnew(l_byteArray)})
        end
        throw({:jreturn, l_inputStream})
    end)
  end


  def jm_addResource(this, p_resource, p_value) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


