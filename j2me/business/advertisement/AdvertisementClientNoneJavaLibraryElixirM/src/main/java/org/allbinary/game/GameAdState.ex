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
# package org.allbinary.game

defmodule GameAdState do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameAdStateBase
  def jinterfaces(), do: [VirtualKeyboardEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onVirtualKeyboardEvent), do: VirtualKeyboardEvent
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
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


  def jnew(p_adConfiguration) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_adConfiguration)
    this
  end

  def jinit(this, p_adConfiguration) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GameAdStateBase.jinit(this, p_adConfiguration)
        GameAdState.jinitfields(this)
        JR.call(VirtualKeyboardEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
    end)
  end


  def jm_onVirtualKeyboardEvent(this, p_virtualKeyboardEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(GameAdStateBase, :jm_onEvent, [this, p_eventObject])
    end)
  end
end


