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
# package org.allbinary.android.api1

defmodule ActivityFractureUtilAPI1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ActivityFractureUtil
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: Activity
  def jparam_type(:jm_setFullScreen), do: Activity
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ActivityFractureUtilAPI1.jnew()) end)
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
    ActivityFractureUtil.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ActivityFractureUtilAPI1.jstatic_instance()
  end


  def jm_process(this, p_activity) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setFullScreen(this, p_activity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(p_activity, :jm_getWindow, []), :jm_setFlags, [JR.get(WindowManager.jstatic_LayoutParams(), :FLAG_FULLSCREEN), JR.get(WindowManager.jstatic_LayoutParams(), :FLAG_FULLSCREEN)])
    end)
  end
end


