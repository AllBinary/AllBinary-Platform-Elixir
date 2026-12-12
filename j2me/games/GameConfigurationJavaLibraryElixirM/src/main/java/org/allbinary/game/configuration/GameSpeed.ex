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
# package org.allbinary.game.configuration

defmodule GameSpeed do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> GameSpeed.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getSpeed(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_speedGameConfiguration = JR.get(GameConfigurationCentral.jm_getInstance(), :SPEED)
        throw({:jreturn, (JR.add((JR.call(JR.call(l_speedGameConfiguration, :jm_getMaxValue, []), :jm_intValue, []) - JR.call(JR.call(l_speedGameConfiguration, :jm_getValue, []), :jm_intValue, [])), 1))})
    end)
  end


  def jm_getDelay(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_speedGameConfiguration = JR.get(GameConfigurationCentral.jm_getInstance(), :SPEED)
        throw({:jreturn, (19 * ((JR.call(JR.call(l_speedGameConfiguration, :jm_getMaxValue, []), :jm_intValue, []) - JR.call(JR.call(l_speedGameConfiguration, :jm_getValue, []), :jm_intValue, []))))})
    end)
  end


  def jm_getInstance() do
    GameSpeed.jstatic_instance()
  end
end


