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
# package org.allbinary.input.automation.robot

defmodule NullInputRobot do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbstractInputRobot
  def jinterfaces(), do: [InputRobotInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_keyPress), do: J.Integer
  def jparam_type(:jm_keyRelease), do: J.Integer
  def jparam_type(:jm_mousePress), do: J.Integer
  def jparam_type(:jm_mouseRelease), do: J.Integer
  def jparam_type(:jm_createScreenCapture), do: J.Rectangle
  def jparam_type(:jm_delay), do: J.Integer
  def jparam_type(:jm_mouseWheel), do: J.Integer
  def jparam_type(:jm_setAutoDelay), do: J.Integer
  def jparam_type(:jm_mouseMove), do: J.Point
  def jparam_type(:jm_mouseMoveToTarget), do: J.Rectangle
  def jparam_type(_), do: nil

def jstatic_LIBRARY_NAME(), do: "null"
  def jstatic_set_LIBRARY_NAME(value), do: JR.static_put(__MODULE__, :LIBRARY_NAME, value)
def jstatic_NAME(), do: "NULL"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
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
        AbstractInputRobot.jinit(this, nil)
        NullInputRobot.jinitfields(this)
    end)
  end


  def jm_getName(this) do
    _ = this
    NullInputRobot.jstatic_NAME()
  end


  def jm_getHelpSet(this) do
    _ = this
    nil
  end


  def jm_getMousePoint(this) do
    _ = this
    PointFactory.jm_getInstance(0, 0)
  end


  def jm_keyPress(this, p_keycode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["KeyCode: " <> JR.str(p_keycode), this, "keyPress"])
    end)
  end


  def jm_keyRelease(this, p_keycode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["KeyCode: " <> JR.str(p_keycode), this, "keyRelease"])
    end)
  end


  def jm_mouseMove(this, p_x, p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["X: " <> JR.str(p_x) <> " Y: " <> JR.str(p_y), this, "mouseMove"])
    end)
  end


  def jm_mousePress(this, p_buttons) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Buttons: " <> JR.str(p_buttons), this, "mousePress"])
    end)
  end


  def jm_mouseRelease(this, p_buttons) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Buttons: " <> JR.str(p_buttons), this, "mouseRelease"])
    end)
  end


  def jm_createScreenCapture(this, p_screenRect) do
    _ = this
    nil
  end


  def jm_delay(this, p_ms) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getAutoDelay(this) do
    _ = this
    -1
  end


  def jm_getPixelColor(this, p_x, p_y) do
    _ = this
    nil
  end


  def jm_isAutoWaitForIdle(this) do
    _ = this
    false
  end


  def jm_mouseWheel(this, p_wheelAmt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setAutoDelay(this, p_ms) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setAutoWaitForIdle(this, p_isOn) when is_boolean(p_isOn) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setAutoWaitForIdle(this, a1), do: JR.scall(AbstractInputRobot, :jm_setAutoWaitForIdle, [this, a1])


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "DirectXWindowsInputRobot"})
    end)
  end


  def jm_waitForIdle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_mouseMove(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbstractInputRobot, :jm_mouseMove, [this, p_point])
    end)
  end


  def jm_mouseMoveToTarget(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbstractInputRobot, :jm_mouseMoveToTarget, [this, p_rectangle])
    end)
  end


  def jm_mouseMoveToTarget(this, p_rectangle, p_x, p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbstractInputRobot, :jm_mouseMoveToTarget, [this, p_rectangle, p_x, p_y])
    end)
  end
end


