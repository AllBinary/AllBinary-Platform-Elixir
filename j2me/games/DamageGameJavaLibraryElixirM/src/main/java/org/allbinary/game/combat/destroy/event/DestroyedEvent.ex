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

defmodule DestroyedEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameCanvas), do: AllBinaryGameCanvas
  def jparam_type(:jm_setLayerInterfaceForCircularStaticPool), do: AllBinaryLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :allBinaryGameCanvas, nil)
    JR.put(this, :allBinaryLayerInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :allBinaryGameCanvas, NullGameCanvas.jm_getInstance())
        JR.rput(this, :allBinaryLayerInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
    nil
  end


  def jnew(p_combatGameCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_combatGameCanvas)
    this
  end

  def jinit(this, p_combatGameCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, DestroyedEventHandler.jm_getInstance())
        DestroyedEvent.jinitfields(this)
        __MODULE__.jm_setAllBinaryGameCanvas(this, p_combatGameCanvas)
    end)
  end


  def jm_getAllBinaryGameCanvas(this) do
    _ = this
    JR.get(this, :allBinaryGameCanvas)
  end


  def jm_getLayerInterface(this) do
    _ = this
    JR.get(this, :allBinaryLayerInterface)
  end


  def jm_setAllBinaryGameCanvas(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :allBinaryGameCanvas, p_allBinaryGameCanvas)
    end)
  end


  def jm_setLayerInterfaceForCircularStaticPool(this, p_allBinaryLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :allBinaryLayerInterface, p_allBinaryLayerInterface)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["DestroyedEvent: \n"])
        JR.call(l_stringBuffer, :jm_append, ["AllBinaryLayerInterface: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :allBinaryLayerInterface), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, ["\nAllBinaryGameCanvas: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(this, :jm_getAllBinaryGameCanvas, [])])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


