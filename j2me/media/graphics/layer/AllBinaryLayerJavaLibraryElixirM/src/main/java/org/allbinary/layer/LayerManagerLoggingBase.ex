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
# package org.allbinary.layer

defmodule LayerManagerLoggingBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_append), do: AllBinaryLayer
  def jparam_type(:jm_remove), do: AllBinaryLayer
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


  def jm_append(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_appendAt(this, p_layerInterface, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_remove(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_removeResult(this, p_layerManager, p_layerInterface, p_result) when is_boolean(p_result) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


