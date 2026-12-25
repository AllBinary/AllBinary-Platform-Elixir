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
# package org.allbinary.logic.system.os.android

defmodule AndroidSystemProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(AndroidSystemProperties.jnew(JR.call(ResourceUtil.jm_getInstance(), :jm_getContext, []))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AndroidSystemProperties.jstatic_SINGLETON()
  end


  def jnew(p_context) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_context)
    this
  end

  def jinit(this, p_context) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getDeviceId(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_getDeviceSoftwareVersion(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getLine1Number(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getNetworkCountryIso(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getNetworkOperator(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getNetworkOperatorName(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getSimCountryIso(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getSimOperator(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getSimOperatorName(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getSimSerialNumber(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getSubscriberId(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getVoiceMailAlphaTag(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getVoiceMailNumber(this) do
    _ = this
    JR.get(JR.get(this, :commonStrings), :DISABLE)
  end


  def jm_getNetworkType(this) do
    _ = this
    -1
  end


  def jm_getPhoneType(this) do
    _ = this
    -1
  end


  def jm_getBoard(this) do
    _ = this
    Build.jstatic_BOARD()
  end


  def jm_getBrand(this) do
    _ = this
    Build.jstatic_BRAND()
  end


  def jm_getDevice(this) do
    _ = this
    Build.jstatic_DEVICE()
  end


  def jm_getFingerprint(this) do
    _ = this
    Build.jstatic_FINGERPRINT()
  end


  def jm_getHost(this) do
    _ = this
    Build.jstatic_HOST()
  end


  def jm_getId(this) do
    _ = this
    Build.jstatic_ID()
  end


  def jm_getModel(this) do
    _ = this
    Build.jstatic_MODEL()
  end


  def jm_getProduct(this) do
    _ = this
    Build.jstatic_PRODUCT()
  end


  def jm_getTags(this) do
    _ = this
    Build.jstatic_TAGS()
  end


  def jm_getTime(this) do
    _ = this
    Build.jstatic_TIME()
  end


  def jm_getType(this) do
    _ = this
    Build.jstatic_TYPE()
  end


  def jm_getUser(this) do
    _ = this
    Build.jstatic_USER()
  end
end


