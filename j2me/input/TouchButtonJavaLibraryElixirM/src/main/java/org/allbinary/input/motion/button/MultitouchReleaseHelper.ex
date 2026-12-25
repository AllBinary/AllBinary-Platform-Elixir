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

defmodule MultitouchReleaseHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ReleaseHelper
  def jstatic_method?(_, _), do: false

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


  def jnew(p_touchButtonRecognizer) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_touchButtonRecognizer)
    this
  end

  def jinit(this, p_touchButtonRecognizer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ReleaseHelper.jinit(this, p_touchButtonRecognizer)
        MultitouchReleaseHelper.jinitfields(this)
    end)
  end


  def jm_release(this, p_touchButtonInput, p_deviceId) when is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_cancelTouchButtonInput = JR.call(CancelTouchButtonInputFactory.jm_getInstance(), :jm_getCancel, [p_touchButtonInput])
        JR.lset(f, :nextTouchButtonInput, nil)
        JR.lset(f, :gameKeyEvent, nil)
        (jloop_n67404 = fn jloop_n67404, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :nextTouchButtonInput, JR.call(JR.get(JR.get(this, :touchButtonRecognizer), :currentlyPressedTouchButtonSingleton), :jm_get, [l_index]))
            if (l_cancelTouchButtonInput == JR.lget(f, :nextTouchButtonInput)) do
                JR.lset(f, :gameKeyEvent, JR.call(JR.lget(f, :nextTouchButtonInput), :jm_getGameKeyEvent, []))
                JR.call(JR.get(JR.get(this, :touchButtonRecognizer), :upGameKeyEventHandler), :jm_fireEvent, [JR.lget(f, :gameKeyEvent)])
                JR.call(JR.call(JR.get(JR.get(this, :touchButtonRecognizer), :upGameKeyEventHandler), :jm_getInstanceForDevice, [p_deviceId]), :jm_fireEvent, [JR.lget(f, :gameKeyEvent)])
                JR.call(JR.get(JR.get(this, :touchButtonRecognizer), :currentlyPressedTouchButtonSingleton), :jm_removeAt, [l_index])
            end
            jloop_n67404.(jloop_n67404, JR.int32(l_index - 1))
          end
        end
        jloop_n67404.(jloop_n67404, JR.int32(JR.call(JR.get(JR.get(this, :touchButtonRecognizer), :currentlyPressedTouchButtonSingleton), :jm_size, []) - 1)))
    end)
  end

  def jm_release(this, a1, a2), do: JR.scall(ReleaseHelper, :jm_release, [this, a1, a2])
end


