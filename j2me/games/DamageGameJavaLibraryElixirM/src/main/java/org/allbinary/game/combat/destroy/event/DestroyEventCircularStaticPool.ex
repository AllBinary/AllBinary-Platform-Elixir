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
# package org.allbinary.game.combat.destroy.event

defmodule DestroyEventCircularStaticPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jparam_type(:jm_init), do: AllBinaryGameCanvas
  def jparam_type(:jm_getInstanceForLayer), do: AllBinaryLayer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> DestroyEventCircularStaticPool.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :EVENT_POOL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :EVENT_POOL, AllBinaryEventCircularPool.jnew(20))
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, DestroyEventCircularStaticPool.jstatic_instance()})
    end)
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


  def jm_init(this, p_combatGameCanvas) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :combatGameCanvas, p_combatGameCanvas)
        JR.call(JR.get(this, :EVENT_POOL), :jm_initAllBinaryEventCircularPool, [DestroyEventFactory.jnew(JR.lget(f, :combatGameCanvas))])
    end)
  end


  def jm_getInstanceForLayer(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.lset(f, :destroyedEvent, JR.call(JR.get(this, :EVENT_POOL), :jm_getNextInstance, []))
        JR.call(JR.lget(f, :destroyedEvent), :jm_setLayerInterfaceForCircularStaticPool, [JR.lget(f, :layerInterface)])
        throw({:jreturn, JR.lget(f, :destroyedEvent)})
    end)
  end
end


