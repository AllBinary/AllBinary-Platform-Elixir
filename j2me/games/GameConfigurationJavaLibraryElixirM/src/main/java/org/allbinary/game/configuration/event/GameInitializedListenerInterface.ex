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
# package org.allbinary.game.configuration.event

defmodule GameInitializedListenerInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [EventListenerInterface]
  def jparam_type(:jm_onGameInitialized), do: GameInitializedEvent
  def jparam_type(_), do: nil



  def jm_onGameInitialized(this, p_gameInitializedEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gameInitializedEvent, p_gameInitializedEvent)
      throw({:jexception, JR.exception("AbstractMethodError", "onGameInitialized")})
    end)
  end
end


