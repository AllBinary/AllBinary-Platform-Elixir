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

defmodule InputRobotInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createScreenCapture), do: J.Rectangle
  def jparam_type(:jm_delay), do: J.Integer
  def jparam_type(:jm_keyPress), do: J.Integer
  def jparam_type(:jm_keyRelease), do: J.Integer
  def jparam_type(:jm_mousePress), do: J.Integer
  def jparam_type(:jm_mouseRelease), do: J.Integer
  def jparam_type(:jm_mouseWheel), do: J.Integer
  def jparam_type(:jm_setAutoDelay), do: J.Integer
  def jparam_type(:jm_mouseMove), do: J.Point
  def jparam_type(:jm_mouseMoveToTarget), do: J.Rectangle
  def jparam_type(_), do: nil



  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getName")})
    end)
  end


  def jm_getHelpSet(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getHelpSet")})
    end)
  end


  def jm_createScreenCapture(this, p_screenRect) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "createScreenCapture")})
    end)
  end


  def jm_delay(this, p_ms) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "delay")})
    end)
  end


  def jm_getAutoDelay(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getAutoDelay")})
    end)
  end


  def jm_getPixelColor(this, p_x, p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getPixelColor")})
    end)
  end


  def jm_isAutoWaitForIdle(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isAutoWaitForIdle")})
    end)
  end


  def jm_keyPress(this, p_keycode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "keyPress")})
    end)
  end


  def jm_keyRelease(this, p_keycode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "keyRelease")})
    end)
  end


  def jm_getMousePoint(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getMousePoint")})
    end)
  end


  def jm_mouseMove(this, p_x, p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseMove")})
    end)
  end


  def jm_mousePress(this, p_buttons) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mousePress")})
    end)
  end


  def jm_mouseRelease(this, p_buttons) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseRelease")})
    end)
  end


  def jm_mouseWheel(this, p_wheelAmt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseWheel")})
    end)
  end


  def jm_setAutoDelay(this, p_ms) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setAutoDelay")})
    end)
  end


  def jm_setAutoWaitForIdle(this, p_isOn) when is_boolean(p_isOn) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setAutoWaitForIdle")})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "toString")})
    end)
  end


  def jm_waitForIdle(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "waitForIdle")})
    end)
  end


  def jm_mouseMove(this, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseMove")})
    end)
  end


  def jm_mouseMoveToTarget(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseMoveToTarget")})
    end)
  end


  def jm_mouseMoveToTarget(this, p_rectangle, p_x, p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseMoveToTarget")})
    end)
  end
end


