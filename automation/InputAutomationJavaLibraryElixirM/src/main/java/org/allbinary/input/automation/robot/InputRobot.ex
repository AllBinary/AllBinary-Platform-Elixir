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

defmodule InputRobot do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [InputRobotInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_mouseMove), do: J.Point
  def jparam_type(:jm_mouseMoveToTarget), do: J.Rectangle
  def jparam_type(:jm_createScreenCapture), do: J.Rectangle
  def jparam_type(:jm_delay), do: J.Integer
  def jparam_type(:jm_keyPress), do: J.Integer
  def jparam_type(:jm_keyRelease), do: J.Integer
  def jparam_type(:jm_mousePress), do: J.Integer
  def jparam_type(:jm_mouseRelease), do: J.Integer
  def jparam_type(:jm_mouseWheel), do: J.Integer
  def jparam_type(:jm_setAutoDelay), do: J.Integer
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "Java Robot"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :robot, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_graphicsDevice) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_graphicsDevice)
    this
  end

  def jinit(this, p_graphicsDevice) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :robot, Robot.jnew(p_graphicsDevice))
    end)
  end


  def jm_getName(this) do
    _ = this
    InputRobot.jstatic_NAME()
  end


  def jm_getHelpSet(this) do
    _ = this
    nil
  end


  def jm_getMousePoint(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_point = JR.call(MouseInfo.jm_getPointerInfo(), :jm_getLocation, [])
        throw({:jreturn, l_point})
    end)
  end


  def jm_mouseMoveToTarget(this, p_rectangle, p_x, p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_point = PointHelper.jm_getCenterPoint(p_rectangle)
        JR.call(JR.get(this, :robot), :jm_mouseMove, [JR.add(JR.get(l_point, :x), p_x), JR.add(JR.get(l_point, :y), p_y)])
        l_message = JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Moved Mouse To: x: "]), :jm_appendint, [JR.get(l_point, :x)]), :jm_append, [" y: "]), :jm_appendint, [JR.get(l_point, :y)]), :jm_append, [" in the middle of: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_rectangle])]), :jm_toString, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [l_message, this, "moveMouseToTarget"])
    end)
  end


  def jm_mouseMove(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_mouseMove, [JR.get(p_point, :x), JR.get(p_point, :y)])
    end)
  end


  def jm_mouseMove(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_mouseMove, [p_x, p_y])
        l_message = JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Moved Mouse To: x: "]), :jm_appendint, [p_x]), :jm_append, [" y: "]), :jm_appendint, [p_y]), :jm_toString, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [l_message, this, "moveMouse"])
    end)
  end

  def jm_mouseMove(this, p_x, p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_mouseMove, [p_x, p_y])
    end)
  end


  def jm_mouseMoveToTarget(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_mouseMoveToTarget, [p_rectangle, 0, 0])
    end)
  end


  def jm_createScreenCapture(this, p_screenRect) do
    _ = this
    JR.call(JR.get(this, :robot), :jm_createScreenCapture, [p_screenRect])
  end


  def jm_delay(this, p_ms) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_delay, [p_ms])
    end)
  end


  def jm_getAutoDelay(this) do
    _ = this
    JR.call(JR.get(this, :robot), :jm_getAutoDelay, [])
  end


  def jm_getPixelColor(this, p_x, p_y) do
    _ = this
    JR.call(JR.get(this, :robot), :jm_getPixelColor, [p_x, p_y])
  end


  def jm_isAutoWaitForIdle(this) do
    _ = this
    JR.call(JR.get(this, :robot), :jm_isAutoWaitForIdle, [])
  end


  def jm_keyPress(this, p_keycode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_keyPress, [p_keycode])
    end)
  end


  def jm_keyRelease(this, p_keycode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_keyRelease, [p_keycode])
    end)
  end



  def jm_mousePress(this, p_buttons) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_mousePress, [p_buttons])
    end)
  end


  def jm_mouseRelease(this, p_buttons) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_mouseRelease, [p_buttons])
    end)
  end


  def jm_mouseWheel(this, p_wheelAmt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_mouseWheel, [p_wheelAmt])
    end)
  end


  def jm_setAutoDelay(this, p_ms) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_setAutoDelay, [p_ms])
    end)
  end


  def jm_setAutoWaitForIdle(this, p_isOn) when is_boolean(p_isOn) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_setAutoWaitForIdle, [p_isOn])
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.get(this, :robot), :jm_toString, [])
  end


  def jm_waitForIdle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :robot), :jm_waitForIdle, [])
    end)
  end


  def jm_on(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_off(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


