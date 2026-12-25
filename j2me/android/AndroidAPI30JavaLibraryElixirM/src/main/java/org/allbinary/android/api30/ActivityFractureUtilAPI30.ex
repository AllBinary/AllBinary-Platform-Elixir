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
# package org.allbinary.android.api30

defmodule ActivityFractureUtilAPI30 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ActivityFractureUtilAPI5
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setFullScreen), do: Activity
  def jparam_type(_), do: nil

def jstatic_instance30(), do: JR.static_get(__MODULE__, :instance30, fn -> nil end)
  def jstatic_set_instance30(value), do: JR.static_put(__MODULE__, :instance30, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance30, fn -> jstatic_set_instance30(ActivityFractureUtilAPI30.jnew()) end)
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
    ActivityFractureUtilAPI5.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ActivityFractureUtilAPI30.jstatic_instance30()
  end


  def jm_setFullScreen(this, p_activity) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_window = JR.call(p_activity, :jm_getWindow, [])
        l_windowInsetsController = WindowCompat.jm_getInsetsController(l_window, JR.call(l_window, :jm_getDecorView, []))
        JR.call(l_windowInsetsController, :jm_hide, [JR.call(WindowInsetsCompat.jstatic_Type(), :jm_systemBars, [])])
        JR.call(l_windowInsetsController, :jm_setSystemBarsBehavior, [WindowInsetsControllerCompat.jstatic_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE()])
    end)
  end
end


