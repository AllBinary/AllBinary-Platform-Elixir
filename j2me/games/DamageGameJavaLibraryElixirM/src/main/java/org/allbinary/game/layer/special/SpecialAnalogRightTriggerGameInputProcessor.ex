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
# package org.allbinary.game.layer.special

defmodule SpecialAnalogRightTriggerGameInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: SpecialGameInputProcessor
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


  def jnew(p_collidableDestroyableDamageableLayer) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_collidableDestroyableDamageableLayer)
    this
  end

  def jinit(this, p_collidableDestroyableDamageableLayer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :collidableDestroyableDamageableLayer, p_collidableDestroyableDamageableLayer)
        SpecialGameInputProcessor.jinit(this, JR.lget(f, :collidableDestroyableDamageableLayer))
        SpecialAnalogRightTriggerGameInputProcessor.jinitfields(this)
    end)
  end


  def jm_processAnalog(this, p_allbinaryLayerManager, p_gameKeyEvent, p_yAnalogValue) when is_integer(p_yAnalogValue) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allbinaryLayerManager, p_allbinaryLayerManager)
      JR.lset(f, :gameKeyEvent, p_gameKeyEvent)
      JR.lset(f, :yAnalogValue, p_yAnalogValue)
        JR.call(JR.get(this, :collidableDestroyableDamageableLayer), :jm_rightTrigger, [JR.lget(f, :allbinaryLayerManager), JR.lget(f, :gameKeyEvent), JR.lget(f, :yAnalogValue)])
    end)
  end

  def jm_processAnalog(this, a1, a2, a3), do: JR.scall(SpecialGameInputProcessor, :jm_processAnalog, [this, a1, a2, a3])
end


