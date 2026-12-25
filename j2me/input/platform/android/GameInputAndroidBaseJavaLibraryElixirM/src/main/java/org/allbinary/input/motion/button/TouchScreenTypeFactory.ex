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
# package org.allbinary.input.motion.button

defmodule TouchScreenTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: Activity
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TouchScreenTypeFactory.jnew()) end)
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
    TouchScreenTypeFactory.jstatic_instance()
  end


  def jm_update(this, p_activity) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        l_touchScreenFactory = TouchScreenFactory.jm_getInstance()
        l_touchScreenTypesFactory = TouchScreenTypesFactory.jm_getInstance()
        l_configuration = JR.call(JR.call(p_activity, :jm_getResources, []), :jm_getConfiguration, [])
        l_touchScreen = JR.get(l_configuration, :touchscreen)
        if (l_touchScreen == Configuration.jstatic_TOUCHSCREEN_FINGER()) do
            JR.call(l_touchScreenFactory, :jm_setTouchScreenType, [JR.get(l_touchScreenTypesFactory, :FINGER)])
            if !JR.call(l_touchScreenFactory, :jm_isTouch, []) do
                PreLogUtil.jm_put("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, JR.get(l_commonStrings, :PROCESS))
                JR.call(l_touchScreenFactory, :jm_setTouch, [true])
            end
        else
            if (l_touchScreen == Configuration.jstatic_TOUCHSCREEN_STYLUS()) do
            JR.call(l_touchScreenFactory, :jm_setTouchScreenType, [JR.get(l_touchScreenTypesFactory, :STYLUS)])
            if !JR.call(l_touchScreenFactory, :jm_isTouch, []) do
                PreLogUtil.jm_put("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, JR.get(l_commonStrings, :PROCESS))
                JR.call(l_touchScreenFactory, :jm_setTouch, [true])
            end
        else
            if (l_touchScreen == Configuration.jstatic_TOUCHSCREEN_NOTOUCH()) do
            JR.call(l_touchScreenFactory, :jm_setTouchScreenType, [JR.get(l_touchScreenTypesFactory, :NOTOUCH)])
        else
            if (l_touchScreen == Configuration.jstatic_TOUCHSCREEN_UNDEFINED()) do
            JR.call(l_touchScreenFactory, :jm_setTouchScreenType, [JR.get(l_touchScreenTypesFactory, :UNDEFINED)])
        end
        end
        end
        end
    end)
  end
end


