# Generated Code Do Not Modify
# package org.platform

defmodule OpenGLResources do
  def jsuper(), do: JObject
def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> OpenGLResources.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, OpenGLResources.jstatic_instance()})
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_isExcluded(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :name, p_name)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getIdentifier(this, p_name, p_defType, p_defPackage) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_defType) or is_nil(p_defType)) and (is_binary(p_defPackage) or is_nil(p_defPackage)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :name, p_name)
      JR.lset(f, :defType, p_defType)
      JR.lset(f, :defPackage, p_defPackage)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_openRawResource(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :id, p_id)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_openRawResourceFromName(this, p_resourceName) when (is_binary(p_resourceName) or is_nil(p_resourceName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :resourceName, p_resourceName)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getResourceAsStream(this, p_resourceName) when (is_binary(p_resourceName) or is_nil(p_resourceName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :resourceName, p_resourceName)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getPackageName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


