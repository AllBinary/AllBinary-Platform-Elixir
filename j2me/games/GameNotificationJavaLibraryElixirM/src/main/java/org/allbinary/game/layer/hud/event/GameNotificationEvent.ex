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
# package org.allbinary.game.layer.hud.event

defmodule GameNotificationEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setString), do: String
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :string, nil)
    JR.put(this, :seconds, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :removeable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :string, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :BLACK))
        
    nil
  end


  def jnew(p_anyType, p_string, p_seconds, p_basicColor, p_permanent) when (is_binary(p_string) or is_nil(p_string)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType, p_string, p_seconds, p_basicColor, p_permanent)
    this
  end

  def jinit(this, p_anyType, p_string, p_seconds, p_basicColor, p_permanent) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_anyType)
        GameNotificationEvent.jinitfields(this)
        JR.call(this, :jm_setString, [p_string])
        JR.rput(this, :seconds, p_seconds)
        JR.call(this, :jm_setBasicColorP, [p_basicColor])
        JR.rput(this, :removeable, p_permanent)
    end)
  end


  def jm_getString(this) do
    _ = this
    JR.get(this, :string)
  end


  def jm_getSeconds(this) do
    _ = this
    JR.get(this, :seconds)
  end


  def jm_getBasicColorP(this) do
    _ = this
    JR.get(this, :basicColor)
  end


  def jm_getPermanent(this) do
    _ = this
    JR.get(this, :removeable)
  end


  def jm_setString(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :string, p_string)
    end)
  end

  def jm_setString(this, a1), do: JR.scall(AllBinaryEventObject, :jm_setString, [this, a1])


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicColor, p_basicColor)
    end)
  end
end


