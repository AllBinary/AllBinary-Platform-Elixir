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

#J2SE - J2ME
defmodule ResourceUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setClassLoader), do: ClassLoader
  def jparam_type(:jm_getResourceAsStream), do: String
  def jparam_type(_), do: nil

def jstatic_classLoader(), do: JR.static_get(__MODULE__, :classLoader, fn -> nil end)
  def jstatic_set_classLoader(value), do: JR.static_put(__MODULE__, :classLoader, value)
def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :classLoader, fn -> jstatic_set_classLoader(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ResourceUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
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
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(CommonStrings.jm_getInstance(), :NOT_IMPLEMENTED), this, "setLoadingPaths"])
    end)
  end


  def jm_setClassLoader(this, p_classLoader) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Resource Loader: "]), :jm_append, [JR.class_name(p_classLoader)]), :jm_toString, []), this, "setClassLoader"])
        ResourceUtil.jstatic_set_classLoader(p_classLoader)
    end)
  end


  def jm_getResourceAsStream(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :inputStream, __MODULE__.jm_getResourceAsStreamAtStart(this, p_resource, 2))
        if (JR.lget(f, :inputStream) == nil) do
            JR.lset(f, :inputStream, __MODULE__.jm_getResourceAsStreamAtStart(this, p_resource, 1))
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
      f = JR.frame()
      _ = f
        l_commonSeps = CommonSeps.jm_getInstance()
        l_index = JR.index_of(p_resource, JR.get(l_commonSeps, :COLON))
        l_resourcePath = JR.substring(p_resource, JR.int32(l_index + p_startIndex))
        JR.lset(f, :inputStream, JR.call(JR.class_name(p_resource), :jm_getResourceAsStream, [l_resourcePath]))
        if (JR.lget(f, :inputStream) != nil) do
            throw({:jreturn, JR.lget(f, :inputStream)})
        end
        l_classLoader = ResourceUtil.jstatic_classLoader()
        JR.lset(f, :inputStream, JR.call(l_classLoader, :jm_getResourceAsStream, [l_resourcePath]))
        if (JR.lget(f, :inputStream) != nil) do
            throw({:jreturn, JR.lget(f, :inputStream)})
        end
        JR.lset(f, :inputStream, JR.call(JR.call(J.Thread.jm_currentThread(), :jm_getContextClassLoader, []), :jm_getResourceAsStream, [l_resourcePath]))
        if (JR.lget(f, :inputStream) != nil) do
            throw({:jreturn, JR.lget(f, :inputStream)})
        end
        throw({:jreturn, JR.lget(f, :inputStream)})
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


