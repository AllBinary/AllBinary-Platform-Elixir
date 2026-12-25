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
# package org.allbinary.android.api16

defmodule ActivityFractureUtilAPI16 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ActivityFractureUtilAPI5
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setFullScreen), do: Activity
  def jparam_type(_), do: nil

def jstatic_instance16(), do: JR.static_get(__MODULE__, :instance16, fn -> nil end)
  def jstatic_set_instance16(value), do: JR.static_put(__MODULE__, :instance16, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance16, fn -> jstatic_set_instance16(ActivityFractureUtilAPI16.jnew()) end)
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
    ActivityFractureUtilAPI16.jstatic_instance16()
  end


  def jm_setFullScreen(this, p_activity) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_decorView = JR.call(JR.call(p_activity, :jm_getWindow, []), :jm_getDecorView, [])
        l_visibility = JR.bit_or(View.jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION(), View.jstatic_SYSTEM_UI_FLAG_FULLSCREEN())
        JR.call(l_decorView, :jm_setSystemUiVisibility, [l_visibility])
    end)
  end
end


