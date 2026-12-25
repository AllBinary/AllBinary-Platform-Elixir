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
# package org.allbinary.graphics.j2me.workarea.tools

defmodule GraphicItemInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setColor), do: J.Color
  def jparam_type(:jm_setPointsInterface), do: Points
  def jparam_type(:jm_setFulcrumPoint), do: GPoint
  def jparam_type(:jm_toDom), do: CanvasDom
  def jparam_type(:jm_addPoint), do: GPoint
  def jparam_type(:jm_mouseEntered), do: J.MouseEvent
  def jparam_type(:jm_mouseExited), do: J.MouseEvent
  def jparam_type(:jm_keyPressed), do: J.KeyEvent
  def jparam_type(:jm_keyReleased), do: J.KeyEvent
  def jparam_type(:jm_keyTyped), do: J.KeyEvent
  def jparam_type(_), do: nil



  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getName")})
    end)
  end


  def jm_setColor(this, p_color) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setColor")})
    end)
  end


  def jm_getTreeNode(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTreeNode")})
    end)
  end


  def jm_getPointsInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getPointsInterface")})
    end)
  end


  def jm_setPointsInterface(this, p_points) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setPointsInterface")})
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isValid")})
    end)
  end


  def jm_isActive(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isActive")})
    end)
  end


  def jm_deactivate(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "deactivate")})
    end)
  end


  def jm_activate(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "activate")})
    end)
  end


  def jm_setFulcrumPoint(this, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setFulcrumPoint")})
    end)
  end


  def jm_translate(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "translate")})
    end)
  end


  def jm_setRotate(this, p_theta) when is_number(p_theta) do
    p_theta = p_theta * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setRotate")})
    end)
  end


  def jm_addRotate(this, p_theta) when is_number(p_theta) do
    p_theta = p_theta * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "addRotate")})
    end)
  end


  def jm_setAngle(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setAngle")})
    end)
  end


  def jm_addAngle(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "addAngle")})
    end)
  end


  def jm_getAngle(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getAngle")})
    end)
  end


  def jm_paint(this, p_g, p_canvasAngle, p_dimension, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "paint")})
    end)
  end


  def jm_toDom(this, p_canvasDom) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "toDom")})
    end)
  end


  def jm_removePoint(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "removePoint")})
    end)
  end


  def jm_addPoint(this, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "addPoint")})
    end)
  end


  def jm_mouseClicked(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseClicked")})
    end)
  end


  def jm_mouseEntered(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseEntered")})
    end)
  end


  def jm_mouseExited(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseExited")})
    end)
  end


  def jm_mousePressed(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mousePressed")})
    end)
  end


  def jm_mouseReleased(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseReleased")})
    end)
  end


  def jm_mouseDragged(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseDragged")})
    end)
  end


  def jm_mouseMoved(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "mouseMoved")})
    end)
  end


  def jm_keyPressed(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "keyPressed")})
    end)
  end


  def jm_keyReleased(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "keyReleased")})
    end)
  end


  def jm_keyTyped(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "keyTyped")})
    end)
  end


  def jm_duplicate(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "duplicate")})
    end)
  end
end


