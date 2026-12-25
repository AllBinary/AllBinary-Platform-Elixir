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

defmodule Intermission do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [IntermissionInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setListener), do: IntermissionEnableListenerInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :enabled, false)
    JR.put(this, :timeElapsedHelper, nil)
    JR.put(this, :intermissionEnableListener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :timeElapsedHelper, TimeDelayHelper.jnew(0))
        JR.rput(this, :intermissionEnableListener, NullIntermissionEnableListener.jm_getInstance())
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


  def jm_setListener(this, p_enableListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :intermissionEnableListener, p_enableListener)
    end)
  end


  def jm_getTimeDelayHelper(this) do
    _ = this
    JR.get(this, :timeElapsedHelper)
  end


  def jm_setEnabled(this, p_enabled) when is_boolean(p_enabled) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :enabled, p_enabled)
        if JR.call(this, :jm_isEnabled, []) do
            JR.call(JR.call(this, :jm_getTimeDelayHelper, []), :jm_setStartTimeTNT, [])
        end
        JR.call(JR.get(this, :intermissionEnableListener), :jm_notifyIntermission, [p_enabled])
    end)
  end


  def jm_isEnabled(this) do
    _ = this
    JR.get(this, :enabled)
  end
end


