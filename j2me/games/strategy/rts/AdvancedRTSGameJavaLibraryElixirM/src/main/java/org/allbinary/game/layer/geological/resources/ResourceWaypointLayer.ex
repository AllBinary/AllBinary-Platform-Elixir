# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

defmodule ResourceWaypointLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: WaypointLayer
  def jstatic_method?(_, _), do: false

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


  def jnew(p_remoteInfo, p_parentLayer, p_groupInterface, p_rootName, p_name, p_animationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_remoteInfo, p_parentLayer, p_groupInterface, p_rootName, p_name, p_animationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y)
    this
  end

  def jinit(this, p_remoteInfo, p_parentLayer, p_groupInterface, p_rootName, p_name, p_animationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        WaypointLayer.jinit(this, p_remoteInfo, p_parentLayer, p_groupInterface, p_rootName, p_name, p_animationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y)
        ResourceWaypointLayer.jinitfields(this)
    end)
  end


  def jm_createHudPaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rtsLayerHudPaintable = GeologicalResourceInfoHudPaintableSingleton.jm_getInstance()
        JR.call(l_rtsLayerHudPaintable, :jm_setBasicColorP, [JR.call(JR.get(this, :allBinaryGameLayerManagerP), :jm_getForegroundBasicColor, [])])
        JR.call(l_rtsLayerHudPaintable, :jm_setRtsLayer, [this])
        throw({:jreturn, l_rtsLayerHudPaintable})
    end)
  end


  def jm_getHudPaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rtsLayerHudPaintable = GeologicalResourceInfoHudPaintableSingleton.jm_getInstance()
        throw({:jreturn, l_rtsLayerHudPaintable})
    end)
  end
end


