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
# package org.allbinary.input.motion.gesture.configuration

defmodule MotionGestureConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setButton), do: String
  def jparam_type(:jm_setColor), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :diagonalMotionGestureAllowed, false)
    JR.put(this, :diagonalTolerance, 0)
    JR.put(this, :minimumMotionGesture, 0)
    JR.put(this, :button, nil)
    JR.put(this, :color, nil)
    JR.put(this, :executingActions, false)
    JR.put(this, :mouseButtonMask, 0)
    JR.put(this, :activeCommands, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :diagonalMotionGestureAllowed, true)
        JR.put(this, :diagonalTolerance, 7)
        JR.put(this, :minimumMotionGesture, 9)
        JR.rput(this, :button, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :color, JR.get(BasicColorFactory.jm_getInstance(), :BLUE))
        JR.put(this, :executingActions, true)
        JR.put(this, :mouseButtonMask, 0)
        JR.rput(this, :activeCommands, BasicArrayListD.jnew())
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_addMotionGestureAction(this, p_list, p_commandAction) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :activeCommands), :jm_add, [MotionGestureToMotionGestureActionAssociation.jnew(p_list, p_commandAction)])
    end)
  end


  def jm_clearMotionGestureAction(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :activeCommands), :jm_clear, [])
    end)
  end


  def jm_getAssociateCommandActionsList(this) do
    _ = this
    JR.get(this, :activeCommands)
  end


  def jm_isDiagonalMotionGestureAllowed(this) do
    _ = this
    JR.get(this, :diagonalMotionGestureAllowed)
  end


  def jm_isExecutingActionsAllowed(this) do
    _ = this
    JR.get(this, :executingActions)
  end


  def jm_setExecutingActionsAllowed(this, p_executingActionAllowed) when is_boolean(p_executingActionAllowed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :executingActions, p_executingActionAllowed)
    end)
  end


  def jm_setDiagonalMotionGestureAllowed(this, p_diagonalMotionGestureAllowed) when is_boolean(p_diagonalMotionGestureAllowed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :diagonalMotionGestureAllowed, p_diagonalMotionGestureAllowed)
    end)
  end


  def jm_getDiagonalTolerance(this) do
    _ = this
    JR.get(this, :diagonalTolerance)
  end


  def jm_setDiagonalTolerance(this, p_diagonalTolerance) when is_integer(p_diagonalTolerance) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :diagonalTolerance, p_diagonalTolerance)
    end)
  end


  def jm_getMinimumMotionGesture(this) do
    _ = this
    JR.get(this, :minimumMotionGesture)
  end


  def jm_setMinimumMotionGesture(this, p_minimumMotionGesture) when is_integer(p_minimumMotionGesture) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :minimumMotionGesture, p_minimumMotionGesture)
    end)
  end


  def jm_getButton(this) do
    _ = this
    JR.get(this, :button)
  end


  def jm_setButton(this, p_button) when (is_binary(p_button) or is_nil(p_button)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :button, p_button)
    end)
  end


  def jm_getColor(this) do
    _ = this
    JR.get(this, :color)
  end


  def jm_setColor(this, p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :color, p_color)
    end)
  end


  def jm_getMouseButtonMask(this) do
    _ = this
    JR.get(this, :mouseButtonMask)
  end


  def jm_setMouseButtonMask(this, p_mouseButtonMask) when is_integer(p_mouseButtonMask) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :mouseButtonMask, p_mouseButtonMask)
    end)
  end
end


