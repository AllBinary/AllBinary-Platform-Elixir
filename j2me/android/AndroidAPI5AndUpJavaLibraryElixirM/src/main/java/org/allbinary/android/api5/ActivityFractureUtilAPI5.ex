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
# package org.allbinary.android.api5

defmodule ActivityFractureUtilAPI5 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ActivityFractureUtilAPI1
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: Activity
  def jparam_type(:jm_isTouch), do: Activity
  def jparam_type(:jm_isMultiTouch), do: Activity
  def jparam_type(:jm_isMultiTouchDistinct), do: Activity
  def jparam_type(_), do: nil

def jstatic_instance5(), do: JR.static_get(__MODULE__, :instance5, fn -> nil end)
  def jstatic_set_instance5(value), do: JR.static_put(__MODULE__, :instance5, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance5, fn -> jstatic_set_instance5(ActivityFractureUtilAPI5.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :FEATURE_TOUCHSCREEN_MULTITOUCH, nil)
    JR.put(this, :FEATURE_TOUCHSCREEN, nil)
    JR.put(this, :FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :FEATURE_TOUCHSCREEN_MULTITOUCH, "android.hardware.touchscreen.multitouch")
        JR.rput(this, :FEATURE_TOUCHSCREEN, "android.hardware.touchscreen")
        JR.rput(this, :FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT, "android.hardware.touchscreen.multitouch.distinct")
    nil
  end

  def jinit(this) do
    ActivityFractureUtilAPI1.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ActivityFractureUtilAPI5.jstatic_instance5()
  end


  def jm_process(this, p_activity) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_touchScreenFactory = TouchScreenFactory.jm_getInstance()
        l_touchScreenTypeFactory = TouchScreenTypeFactory.jm_getInstance()
        JR.call(l_touchScreenFactory, :jm_setTouch, [__MODULE__.jm_isTouch(this, p_activity)])
        JR.call(l_touchScreenFactory, :jm_setMultiTouch, [__MODULE__.jm_isMultiTouch(this, p_activity)])
        JR.call(l_touchScreenFactory, :jm_setMultiTouchDistinct, [__MODULE__.jm_isMultiTouchDistinct(this, p_activity)])
        JR.call(l_touchScreenTypeFactory, :jm_update, [p_activity])
        l_commonStrings = CommonStrings.jm_getInstance()
        PreLogUtil.jm_put(JR.call(l_touchScreenFactory, :jm_toString, []), this, JR.get(l_commonStrings, :PROCESS))
    end)
  end


  def jm_isTouch(this, p_activity) do
    _ = this
    __MODULE__.jm_isFeature(this, p_activity, JR.get(this, :FEATURE_TOUCHSCREEN))
  end


  def jm_isMultiTouch(this, p_activity) do
    _ = this
    __MODULE__.jm_isFeature(this, p_activity, JR.get(this, :FEATURE_TOUCHSCREEN_MULTITOUCH))
  end


  def jm_isMultiTouchDistinct(this, p_activity) do
    _ = this
    __MODULE__.jm_isFeature(this, p_activity, JR.get(this, :FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT))
  end


  def jm_isFeature(this, p_activity, p_property) when (is_binary(p_property) or is_nil(p_property)) do
    _ = this
    JR.call(JR.call(p_activity, :jm_getPackageManager, []), :jm_hasSystemFeature, [p_property])
  end

  def jm_isFeature(this, a1, a2), do: JR.scall(ActivityFractureUtilAPI1, :jm_isFeature, [this, a1, a2])
end


