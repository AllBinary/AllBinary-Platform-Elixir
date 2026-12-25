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
# package org.allbinary.bounds

defmodule LayerBounds do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BoundsChangeEventListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: BoundsVisitorInterface
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onBoundsChangeEvent), do: BoundsChangeEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :rectangle, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_rectangle) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rectangle)
    this
  end

  def jinit(this, p_rectangle) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :rectangle, p_rectangle)
    end)
  end


  def jm_getRectangleP(this) do
    _ = this
    JR.get(this, :rectangle)
  end


  def jm_visit(this, p_boundsVisitorInterface) do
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
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onBoundsChangeEvent(this, p_boundsChangeEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rectangle, JR.call(p_boundsChangeEvent, :jm_getRectangle, []))
    end)
  end
end


