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
# package org.allbinary.game.displayable

defmodule AlwaysRepaintBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RepaintBehavior
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_repaint), do: MidpCanvas
  def jparam_type(:jm_onChangeRepaint), do: MidpCanvas
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> nil end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceC, fn -> jstatic_set_instanceC(AlwaysRepaintBehavior.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NAME_pAlwaysRepaintBehavior, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NAME_pAlwaysRepaintBehavior, "AlwaysRepaintBehavior")
    nil
  end

  def jinit(this) do
    RepaintBehavior.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AlwaysRepaintBehavior.jstatic_instanceC()
  end


  def jm_repaint(this, p_canvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        if JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL)]) do
            JR.call(DisplayInfoSingleton.jm_getInstance(), :jm_process, [])
        else
            l_thread = J.Thread.jnew(RepaintRunnable.jnew(p_canvas), JR.get(this, :NAME_pAlwaysRepaintBehavior))
            JR.call(l_thread, :jm_start, [])
        end
    end)
  end


  def jm_onChangeRepaint(this, p_canvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


