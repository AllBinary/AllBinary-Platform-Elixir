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
# package org.allbinary.game.layer.pickup

defmodule PickedUpLayerInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PickedUpLayerInterfaceFactoryBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :pickedUpLayerType, nil)
    JR.put(this, :iconLayer, nil)
    JR.put(this, :animationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_pickeUpLayerType, p_iconLayer, p_animationInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_pickeUpLayerType, p_iconLayer, p_animationInterface)
    this
  end

  def jinit(this, p_pickeUpLayerType, p_iconLayer, p_animationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      PickedUpLayerInterfaceFactoryBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :pickedUpLayerType, p_pickeUpLayerType)
        JR.rput(this, :animationInterface, p_animationInterface)
        JR.rput(this, :iconLayer, p_iconLayer)
    end)
  end


  def jm_getIconLayer(this) do
    _ = this
    JR.get(this, :iconLayer)
  end


  def jm_getAnimationInterface(this) do
    _ = this
    JR.get(this, :animationInterface)
  end


  def jm_getPickedUpLayerType(this) do
    _ = this
    JR.get(this, :pickedUpLayerType)
  end
end


