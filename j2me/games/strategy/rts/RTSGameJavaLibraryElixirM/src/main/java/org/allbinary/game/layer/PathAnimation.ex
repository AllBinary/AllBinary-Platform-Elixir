# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

defmodule PathAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Animation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :linePathAnimation, nil)
    JR.put(this, :pathFindingLayer, nil)
    JR.put(this, :allBinaryGameLayerManagerP, nil)
    JR.put(this, :startColor, nil)
    JR.put(this, :middleColor, nil)
    JR.put(this, :endColor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
        
        JR.put(this, :allBinaryGameLayerManagerP, AllBinaryGameLayerManager.jm_getNullInstance())
        JR.put(this, :startColor, JR.get(BasicColorFactory.jm_getInstance(), :RED))
        JR.put(this, :middleColor, JR.get(BasicColorFactory.jm_getInstance(), :BLUE))
        JR.put(this, :endColor, JR.get(BasicColorFactory.jm_getInstance(), :GREEN))
    nil
  end


  def jnew(p_pathFindingLayer, p_linePathAnimation) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_pathFindingLayer, p_linePathAnimation)
    this
  end

  def jinit(this, p_pathFindingLayer, p_linePathAnimation) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayer, p_pathFindingLayer)
      JR.lset(f, :linePathAnimation, p_linePathAnimation)
      Animation.jinit(this)
      jinitfields(this)
        JR.put(this, :pathFindingLayer, JR.lget(f, :pathFindingLayer))
        JR.put(this, :linePathAnimation, JR.lget(f, :linePathAnimation))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        JR.put(this, :allBinaryGameLayerManagerP, JR.lget(f, :allBinaryGameLayerManager))
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        try do
            JR.lset(f, :waypointBehaviorBase, JR.call(JR.get(this, :pathFindingLayer), :jm_getWaypointBehavior, []))
            if (JR.lget(f, :waypointBehaviorBase) != nil) do
                JR.lset(f, :geographicMapCellHistory, JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getCurrentGeographicMapCellHistory, []))
                JR.lset(f, :list, JR.call(JR.lget(f, :geographicMapCellHistory), :jm_getTracked, []))
                JR.lset(f, :size, JR.call(JR.lget(f, :list), :jm_size, []))
                if (JR.lget(f, :size) > 0) do
                    JR.lset(f, :geographicMapCompositeInterface, JR.get(this, :allBinaryGameLayerManagerP))
                    JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
                    JR.lset(f, :tiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
                    JR.lset(f, :geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
                    JR.lset(f, :nextPoint, nil)
                    JR.lset(f, :point, nil)
                    JR.lset(f, :start, JR.int32(JR.lget(f, :size) - 2))
                    JR.lset(f, :index, 0)
                    JR.jfor(fn -> (JR.lget(f, :index) < JR.int32(JR.lget(f, :size) - 1)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                        if (JR.lget(f, :index) == JR.lget(f, :start)) do
                            JR.call(this, :jm_setBasicColorP, [JR.get(this, :startColor)])
                            JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [JR.lget(f, :graphics), JR.call(this, :jm_getBasicColorP, []), JR.call(this, :jm_getColor, [])])
                        else
                            if JR.call(JR.lget(f, :geographicMapCellHistory), :jm_isVisited, [JR.lget(f, :geographicMapCellPosition)]) do
                            JR.call(this, :jm_setBasicColorP, [JR.get(this, :endColor)])
                            JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [JR.lget(f, :graphics), JR.call(this, :jm_getBasicColorP, []), JR.call(this, :jm_getColor, [])])
                        else
                            JR.call(this, :jm_setBasicColorP, [JR.get(this, :middleColor)])
                            JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [JR.lget(f, :graphics), JR.call(this, :jm_getBasicColorP, []), JR.call(this, :jm_getColor, [])])
                        end
                        end
                        JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
                        JR.lset(f, :point, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getMidPoint, []))
                        JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :list), :jm_get, [JR.int32(JR.lget(f, :index) + 1)]))
                        JR.lset(f, :nextPoint, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getMidPoint, []))
                        JR.call(JR.get(this, :linePathAnimation), :jm_paint, [JR.lget(f, :graphics), JR.lget(f, :point), JR.lget(f, :nextPoint), JR.lget(f, :tiledLayer)])
                    end)
                end
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Cleared Target", this, JR.get(CanvasStrings.jm_getInstance(), :PAINT)])
        end
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])
end


