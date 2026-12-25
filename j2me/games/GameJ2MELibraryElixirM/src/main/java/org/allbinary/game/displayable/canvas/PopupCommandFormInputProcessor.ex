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
# package org.allbinary.game.displayable.canvas

defmodule PopupCommandFormInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CommandFormInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processMotionInput), do: MotionGestureEvent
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


  def jnew(p_gameKeyEventList, p_playerInputId, p_gameCanvas, p_form, p_popupMenuInputProcessor) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas, p_form, p_popupMenuInputProcessor)
    this
  end

  def jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas, p_form, p_popupMenuInputProcessor) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CommandFormInputProcessor.jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas, p_form)
        PopupCommandFormInputProcessor.jinitfields(this)
    end)
  end


  def jm_processInput(this, p_key) when is_integer(p_key) do
    _ = this
    JR.scall(CommandFormInputProcessor, :jm_processInput, [this, p_key])
  end

  def jm_processInput(this, a1), do: JR.scall(CommandFormInputProcessor, :jm_processInput, [this, a1])


  def jm_processMotionInput(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(CommandFormInputProcessor, :jm_processMotionInput, [this, p_motionGestureEvent])
    end)
  end
end


