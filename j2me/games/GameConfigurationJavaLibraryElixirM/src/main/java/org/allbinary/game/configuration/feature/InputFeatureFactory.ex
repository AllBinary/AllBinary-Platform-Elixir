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
# package org.allbinary.game.configuration.feature

defmodule InputFeatureFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(InputFeatureFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :REMOVE_DUPLICATE_KEY_PRESSES, nil)
    JR.put(this, :INPUT_MAPPING, nil)
    JR.put(this, :MULTI_KEY_PRESS, nil)
    JR.put(this, :SINGLE_KEY_REPEAT_PRESS, nil)
    JR.put(this, :SINGLE_KEY_PRESS, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :REMOVE_DUPLICATE_KEY_PRESSES, InputFeature.jnew("Remove Duplicate Key Presses"))
        JR.rput(this, :INPUT_MAPPING, InputFeature.jnew("Input Mapping"))
        JR.rput(this, :MULTI_KEY_PRESS, InputFeature.jnew("Multi Key Press"))
        JR.rput(this, :SINGLE_KEY_REPEAT_PRESS, InputFeature.jnew("Single Key Repeat Press"))
        JR.rput(this, :SINGLE_KEY_PRESS, InputFeature.jnew("Single Key Press"))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    InputFeatureFactory.jstatic_instance()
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


  def jm_isSingleKeyProcessing(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        if (JR.call(l_features, :jm_isFeature, [JR.get(this, :SINGLE_KEY_REPEAT_PRESS)]) || JR.call(l_features, :jm_isFeature, [JR.get(this, :SINGLE_KEY_PRESS)])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end
end


