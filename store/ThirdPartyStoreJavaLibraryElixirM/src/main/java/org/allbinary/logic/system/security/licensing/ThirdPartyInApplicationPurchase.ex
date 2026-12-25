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
# package org.allbinary.logic.system.security.licensing

defmodule ThirdPartyInApplicationPurchase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ThirdPartyInApplicationPurchaseInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isPurchased), do: LockableFeature
  def jparam_type(:jm_onSaveInstanceState), do: JObject
  def jparam_type(:jm_requestPurchase), do: LockableFeature
  def jparam_type(:jm_add), do: LockableFeature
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_isPurchased(this, p_lockableFeature) do
    _ = this
    false
  end


  def jm_onCreate(this, p_anyType, p_stateObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onDestroy(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onStart(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onActivityResult(this, p_requestCode, p_resultCode, p_dataObject) when is_integer(p_requestCode) and is_integer(p_resultCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onSaveInstanceState(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onStop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_requestPurchase(this, p_lockableFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_requestReceipts(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_add(this, p_lockableFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getUserName(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_isEnabled(this) do
    _ = this
    false
  end


  def jm_requestProducts(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


