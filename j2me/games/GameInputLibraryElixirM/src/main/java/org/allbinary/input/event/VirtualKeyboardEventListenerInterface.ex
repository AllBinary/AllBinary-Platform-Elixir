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
# package org.allbinary.input.event

defmodule VirtualKeyboardEventListenerInterface do
  def jsuper(), do: JObject
  def jinterfaces(), do: [EventListenerInterface]


  def jm_onVirtualKeyboardEvent(this, p_virtualKeyboardEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :virtualKeyboardEvent, p_virtualKeyboardEvent)
      throw({:jexception, JR.exception("AbstractMethodError", "onVirtualKeyboardEvent")})
    end)
  end
end


