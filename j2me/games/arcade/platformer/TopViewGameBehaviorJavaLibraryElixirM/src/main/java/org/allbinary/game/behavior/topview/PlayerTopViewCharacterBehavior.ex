# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

defmodule PlayerTopViewCharacterBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TopViewCharacterBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end

  def jinit(this) do
    TopViewCharacterBehavior.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_terrainEvent(this, p_layer, p_direction, p_x, p_y, p_geographicMapInterfaceArray, p_geographicMapCellPosition) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(TrackingEventHandler.jm_getInstance(), :jm_fireEvent, [JR.call(TrackingEventCircularStaticPool.jm_getInstance(), :jm_getNextInstance, [p_layer])])
    end)
  end

  def jm_terrainEvent(this, a1, a2, a3, a4, a5, a6), do: JR.scall(TopViewCharacterBehavior, :jm_terrainEvent, [this, a1, a2, a3, a4, a5, a6])


  def jm_terrainMove(this, p_layer, p_geographicMapInterfaceArray, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_basicGeographicMapUtil = BasicGeographicMapUtil.jm_getInstance()
        JR.call(l_basicGeographicMapUtil, :jm_setPosition, [p_geographicMapInterfaceArray, p_x, p_y])
    end)
  end

  def jm_terrainMove(this, a1, a2, a3, a4), do: JR.scall(TopViewCharacterBehavior, :jm_terrainMove, [this, a1, a2, a3, a4])


  def jm_moveIfOnScreen(this, p_layer, p_ax, p_ay) when is_integer(p_ax) and is_integer(p_ay) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_moveIfOnScreen(this, a1, a2, a3), do: JR.scall(TopViewCharacterBehavior, :jm_moveIfOnScreen, [this, a1, a2, a3])


  def jm_isTiledLayerMoveable(this, p_terrainTiledLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    _ = this
    ((((JR.int32(JR.call(p_terrainTiledLayer, :jm_getXP, []) + JR.call(DisplayInfoSingleton.jm_getInstance(), :jm_getLastWidth, [])) < JR.call(p_terrainTiledLayer, :jm_getWidth, [])) || (p_x < 0))) && (((JR.call(p_terrainTiledLayer, :jm_getXP, []) > 0) || (p_x > 0))))
  end

  def jm_isTiledLayerMoveable(this, a1, a2, a3), do: JR.scall(TopViewCharacterBehavior, :jm_isTiledLayerMoveable, [this, a1, a2, a3])
end


