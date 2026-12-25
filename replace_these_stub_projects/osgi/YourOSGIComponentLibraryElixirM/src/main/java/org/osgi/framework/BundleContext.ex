# Generated Code Do Not Modify
# package org.osgi.framework

defmodule BundleContext do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_installBundle), do: String
  def jparam_type(:jm_getService), do: ServiceReference
  def jparam_type(:jm_getServiceReference), do: String
  def jparam_type(_), do: nil



  def jm_getBundles(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getBundles")})
    end)
  end


  def jm_installBundle(this, p_location) when (is_binary(p_location) or is_nil(p_location)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "installBundle")})
    end)
  end


  def jm_registerService(this, p_clazz, p_service, p_properties) when (is_binary(p_clazz) or is_nil(p_clazz)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "registerService")})
    end)
  end


  def jm_getService(this, p_reference) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getService")})
    end)
  end


  def jm_getServiceReferences(this, p_clazz, p_filter) when (is_binary(p_clazz) or is_nil(p_clazz)) and (is_binary(p_filter) or is_nil(p_filter)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getServiceReferences")})
    end)
  end


  def jm_getServiceReference(this, p_clazz) when (is_binary(p_clazz) or is_nil(p_clazz)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getServiceReference")})
    end)
  end
end


