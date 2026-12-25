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
# package org.allbinary.canvas

defmodule FullScreenUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: MidpCanvas
  def jparam_type(:jm_isScreenChangeCanvas), do: MidpCanvas
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(FullScreenUtil.jnew()) end)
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
    FullScreenUtil.jstatic_instance()
  end


  def jm_initOnRun(this, p_fullScreenInterface, p_commandListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call((p_fullScreenInterface), :jm_waitOnNotify, [0])
        if (p_commandListener != nil) do
            __MODULE__.jm_init(this, p_fullScreenInterface)
        end
    end)
  end


  def jm_init(this, p_fullScreenInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_mainFeatureFactory = MainFeatureFactory.jm_getInstance()
        l_features = Features.jm_getInstance()
        if JR.call(l_features, :jm_isFeature, [JR.get(l_mainFeatureFactory, :FULL_SCREEN)]) do
            JR.call(p_fullScreenInterface, :jm_setFullScreenMode, [true])
        else
            JR.call(p_fullScreenInterface, :jm_setFullScreenMode, [false])
        end
    end)
  end


  def jm_isScreenChange(this, p_isFullScreen) when is_boolean(p_isFullScreen) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_mainFeatureFactory = MainFeatureFactory.jm_getInstance()
        l_features = Features.jm_getInstance()
        if (JR.call(l_features, :jm_isFeature, [JR.get(l_mainFeatureFactory, :FULL_SCREEN)]) != p_isFullScreen) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isScreenChangeCanvas(this, p_fullScreenInterface) do
    _ = this
    __MODULE__.jm_isScreenChange(this, JR.call(p_fullScreenInterface, :jm_isFullScreenMode, []))
  end
end


