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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        JR.rput(this, :allBinaryGameLayerManagerP, AllBinaryGameLayerManager.jm_getNullInstance())
        JR.rput(this, :startColor, JR.get(BasicColorFactory.jm_getInstance(), :RED))
        JR.rput(this, :middleColor, JR.get(BasicColorFactory.jm_getInstance(), :BLUE))
        JR.rput(this, :endColor, JR.get(BasicColorFactory.jm_getInstance(), :GREEN))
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
      Animation.jinit(this)
      jinitfields(this)
        JR.rput(this, :pathFindingLayer, p_pathFindingLayer)
        JR.rput(this, :linePathAnimation, p_linePathAnimation)
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :allBinaryGameLayerManagerP, p_allBinaryGameLayerManager)
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_waypointBehaviorBase = JR.call(JR.get(this, :pathFindingLayer), :jm_getWaypointBehavior, [])
            if (l_waypointBehaviorBase != nil) do
                l_geographicMapCellHistory = JR.call(l_waypointBehaviorBase, :jm_getCurrentGeographicMapCellHistory, [])
                l_list = JR.call(l_geographicMapCellHistory, :jm_getTracked, [])
                l_size = JR.call(l_list, :jm_size, [])
                if (l_size > 0) do
                    l_geographicMapCompositeInterface = JR.get(this, :allBinaryGameLayerManagerP)
                    l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
                    l_tiledLayer = JR.call(l_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
                    JR.lset(f, :geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
                    JR.lset(f, :nextPoint, nil)
                    JR.lset(f, :point, nil)
                    l_start = JR.int32(l_size - 2)
                    (jloop_n77129 = fn jloop_n77129, l_index ->
                      if (l_index < JR.int32(l_size - 1)) do
                        if (l_index == l_start) do
                            JR.call(this, :jm_setBasicColorP, [JR.get(this, :startColor)])
                            JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [p_graphics, JR.call(this, :jm_getBasicColorP, []), JR.call(this, :jm_getColor, [])])
                        else
                            if JR.call(l_geographicMapCellHistory, :jm_isVisited, [JR.lget(f, :geographicMapCellPosition)]) do
                            JR.call(this, :jm_setBasicColorP, [JR.get(this, :endColor)])
                            JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [p_graphics, JR.call(this, :jm_getBasicColorP, []), JR.call(this, :jm_getColor, [])])
                        else
                            JR.call(this, :jm_setBasicColorP, [JR.get(this, :middleColor)])
                            JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [p_graphics, JR.call(this, :jm_getBasicColorP, []), JR.call(this, :jm_getColor, [])])
                        end
                        end
                        JR.lset(f, :geographicMapCellPosition, JR.call(l_list, :jm_get, [l_index]))
                        JR.lset(f, :point, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getMidPoint, []))
                        JR.lset(f, :geographicMapCellPosition, JR.call(l_list, :jm_get, [JR.int32(l_index + 1)]))
                        JR.lset(f, :nextPoint, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getMidPoint, []))
                        JR.call(JR.get(this, :linePathAnimation), :jm_paint, [p_graphics, JR.lget(f, :point), JR.lget(f, :nextPoint), l_tiledLayer])
                        jloop_n77129.(jloop_n77129, JR.int32(l_index + 1))
                      end
                    end
                    jloop_n77129.(jloop_n77129, 0))
                end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Cleared Target", this, JR.get(CanvasStrings.jm_getInstance(), :PAINT)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])
end


