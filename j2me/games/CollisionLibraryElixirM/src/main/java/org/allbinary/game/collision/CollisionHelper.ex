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
# package org.allbinary.game.collision

defmodule CollisionHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isCollidable), do: CollidableCompositeLayer
  def jparam_type(:jm_setOwnerLayerInterface), do: AllBinaryLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :sourceLayerInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_sourceLayerInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_sourceLayerInterface)
    this
  end

  def jinit(this, p_sourceLayerInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :sourceLayerInterface, p_sourceLayerInterface)
    end)
  end


  def jm_isCollidable(this, p_layerInterface) do
    _ = this
    true
  end


  def jm_getOwnerLayerInterface(this) do
    _ = this
    JR.get(this, :sourceLayerInterface)
  end


  def jm_setOwnerLayerInterface(this, p_sourceLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :sourceLayerInterface, p_sourceLayerInterface)
    end)
  end
end


