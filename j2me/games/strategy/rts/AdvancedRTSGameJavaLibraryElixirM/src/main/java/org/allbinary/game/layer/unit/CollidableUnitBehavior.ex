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
# package org.allbinary.game.layer.unit

defmodule CollidableUnitBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: CollidableRTSBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layerPartialCellPositionsUtil, nil)
    JR.put(this, :simpleSteeringVisitor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :layerPartialCellPositionsUtil, LayerPartialCellPositionsUtil.jm_getInstance())
        JR.put(this, :simpleSteeringVisitor, SimpleSteeringVisitor.jnew())
    nil
  end


  def jnew(p_collidable) when is_boolean(p_collidable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_collidable)
    this
  end

  def jinit(this, p_collidable) when is_boolean(p_collidable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :collidable, p_collidable)
        CollidableRTSBehavior.jinit(this, JR.lget(f, :collidable))
        CollidableUnitBehavior.jinitfields(this)
    end)
  end


  def jm_collideNone(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      JR.lset(f, :collidableInterfaceCompositeInterface, p_collidableInterfaceCompositeInterface)
        JR.call(this, :jm_chase, [JR.lget(f, :ownerLayer), JR.lget(f, :collidableInterfaceCompositeInterface)])
        JR.lset(f, :rtsLayer, JR.lget(f, :collidableInterfaceCompositeInterface))
        if (JR.call(JR.lget(f, :rtsLayer), :jm_getType, []) == UnitLayer.jm_getStaticType()) do
            JR.call(this, :jm_collideUnit, [JR.lget(f, :ownerLayer), JR.lget(f, :rtsLayer)])
        end
    end)
  end


  def jm_steer(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      JR.lset(f, :collidableInterfaceCompositeInterface, p_collidableInterfaceCompositeInterface)
        JR.lset(f, :ownerUnitLayer, JR.lget(f, :ownerLayer))
        JR.lset(f, :unitLayer, JR.lget(f, :collidableInterfaceCompositeInterface))
        JR.lset(f, :angleInfo2, JR.call(JR.call(JR.lget(f, :unitLayer), :jm_getRotationAnimationInterface, []), :jm_getAngleInfoP, []))
        JR.lset(f, :angleInfo, JR.call(JR.call(JR.lget(f, :ownerUnitLayer), :jm_getRotationAnimationInterface, []), :jm_getAngleInfoP, []))
        JR.lset(f, :angle, (JR.call(JR.lget(f, :angleInfo), :jm_getAngle, []) - JR.call(JR.lget(f, :angleInfo2), :jm_getAngle, [])))
        if ((JR.lget(f, :angle) < 90) || (JR.lget(f, :angle) > 270)) do
            throw({:jreturn, true})
        else
            if ((JR.lget(f, :angle) >= 90) || (JR.lget(f, :angle) <= 270)) do
            JR.call(JR.call(JR.lget(f, :ownerUnitLayer), :jm_getGameKeyEventList, []), :jm_add, [JR.call(GameKeyEventFactory.jm_getInstance(), :jm_getInstanceForKey, [JR.lget(f, :ownerUnitLayer), Canvas.jstatic_RIGHT()])])
            throw({:jreturn, false})
        end
        end
        throw({:jexception, JR.exception("Exception", "Error")})
    end)
  end


  def jm_chase(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      JR.lset(f, :collidableInterfaceCompositeInterface, p_collidableInterfaceCompositeInterface)
        JR.lset(f, :rtsLayer, JR.lget(f, :collidableInterfaceCompositeInterface))
        if (JR.call(JR.lget(f, :rtsLayer), :jm_getType, []) == UnitLayer.jm_getStaticType()) do
            if !JR.call(JR.call(JR.get(this, :simpleSteeringVisitor), :jm_getList, []), :jm_contains, [JR.lget(f, :collidableInterfaceCompositeInterface)]) do
                JR.call(JR.call(JR.get(this, :simpleSteeringVisitor), :jm_getList, []), :jm_add, [JR.lget(f, :collidableInterfaceCompositeInterface)])
            end
            JR.lset(f, :ownerUnitLayer, JR.lget(f, :ownerLayer))
            JR.lset(f, :list, JR.call(JR.call(JR.lget(f, :ownerUnitLayer), :jm_getUnitWaypointBehavior, []), :jm_getSteeringVisitorList, []))
            if !JR.call(JR.lget(f, :list), :jm_contains, [JR.get(this, :simpleSteeringVisitor)]) do
                JR.call(JR.lget(f, :list), :jm_add, [JR.get(this, :simpleSteeringVisitor)])
            end
        end
    end)
  end


  def jm_collideUnit(this, p_ownerLayer, p_unitLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      JR.lset(f, :unitLayer, p_unitLayer)
        JR.lset(f, :ownerUnitLayer, JR.lget(f, :ownerLayer))
        JR.lset(f, :partialPositionList, UnitLayer.jm_getPartialpositionlist())
        JR.lset(f, :geographicMapCompositeInterface, JR.get(JR.lget(f, :ownerUnitLayer), :allBinaryGameLayerManagerP))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.lset(f, :basicGeographicMap, JR.lget(f, :geographicMapInterface))
        JR.lset(f, :dropCellPositionHistory, DropCellPositionHistory.jm_getInstance())
        JR.lset(f, :tiledLayerUtil, TiledLayerUtil.jm_getInstance())
        JR.lset(f, :tiledLayer, JR.call(JR.lget(f, :basicGeographicMap), :jm_getAllBinaryTiledLayer, []))
        if ((JR.call(JR.lget(f, :ownerLayer), :jm_getXP, []) < JR.call(JR.lget(f, :unitLayer), :jm_getXP, [])) && (JR.call(JR.lget(f, :ownerLayer), :jm_getX2, []) > JR.call(JR.lget(f, :unitLayer), :jm_getXP, []))) do
            JR.lset(f, :diff, JR.add(JR.call(JR.lget(f, :ownerLayer), :jm_getWidth, []), 1))
            JR.call(JR.get(this, :layerPartialCellPositionsUtil), :jm_getAllDXY, [JR.lget(f, :basicGeographicMap), JR.lget(f, :ownerLayer), -JR.lget(f, :diff), 0, JR.lget(f, :partialPositionList)])
            if !JR.call(JR.lget(f, :dropCellPositionHistory), :jm_anyCellPositionWithDrop, [JR.lget(f, :partialPositionList)]) do
                JR.lset(f, :x, (JR.call(JR.lget(f, :unitLayer), :jm_getXP, []) - JR.lget(f, :diff)))
                JR.lset(f, :y, JR.call(JR.lget(f, :ownerLayer), :jm_getYP, []))
                JR.lset(f, :x, JR.call(JR.lget(f, :tiledLayerUtil), :jm_keepOnMapX, [JR.lget(f, :tiledLayer), JR.lget(f, :x), JR.call(JR.lget(f, :ownerLayer), :jm_getWidth, [])]))
                JR.lset(f, :y, JR.call(JR.lget(f, :tiledLayerUtil), :jm_keepOnMapY, [JR.lget(f, :tiledLayer), JR.lget(f, :y), JR.call(JR.lget(f, :ownerLayer), :jm_getHeight, [])]))
                JR.call(JR.lget(f, :ownerLayer), :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(JR.lget(f, :ownerLayer), :jm_getZP, [])])
            end
            JR.call(JR.get(this, :layerPartialCellPositionsUtil), :jm_getAllDXY, [JR.lget(f, :basicGeographicMap), JR.lget(f, :unitLayer), JR.lget(f, :diff), 0, JR.lget(f, :partialPositionList)])
            if !JR.call(JR.lget(f, :dropCellPositionHistory), :jm_anyCellPositionWithDrop, [JR.lget(f, :partialPositionList)]) do
                JR.lset(f, :x, JR.add(JR.call(JR.lget(f, :unitLayer), :jm_getXP, []), JR.lget(f, :diff)))
                JR.lset(f, :y, JR.call(JR.lget(f, :unitLayer), :jm_getYP, []))
                JR.lset(f, :x, JR.call(JR.lget(f, :tiledLayerUtil), :jm_keepOnMapX, [JR.lget(f, :tiledLayer), JR.lget(f, :x), JR.call(JR.lget(f, :unitLayer), :jm_getWidth, [])]))
                JR.lset(f, :y, JR.call(JR.lget(f, :tiledLayerUtil), :jm_keepOnMapY, [JR.lget(f, :tiledLayer), JR.lget(f, :y), JR.call(JR.lget(f, :unitLayer), :jm_getHeight, [])]))
                JR.call(JR.lget(f, :unitLayer), :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(JR.lget(f, :unitLayer), :jm_getZP, [])])
            end
        end
        if ((JR.call(JR.lget(f, :ownerLayer), :jm_getYP, []) < JR.call(JR.lget(f, :unitLayer), :jm_getYP, [])) && (JR.call(JR.lget(f, :ownerLayer), :jm_getY2, []) > JR.call(JR.lget(f, :unitLayer), :jm_getYP, []))) do
            JR.lset(f, :diff, JR.add(JR.call(JR.lget(f, :ownerLayer), :jm_getHeight, []), 1))
            JR.call(JR.get(this, :layerPartialCellPositionsUtil), :jm_getAllDXY, [JR.lget(f, :basicGeographicMap), JR.lget(f, :ownerLayer), 0, -JR.lget(f, :diff), JR.lget(f, :partialPositionList)])
            if !JR.call(JR.lget(f, :dropCellPositionHistory), :jm_anyCellPositionWithDrop, [JR.lget(f, :partialPositionList)]) do
                JR.lset(f, :x, JR.call(JR.lget(f, :ownerLayer), :jm_getXP, []))
                JR.lset(f, :y, (JR.call(JR.lget(f, :unitLayer), :jm_getYP, []) - JR.lget(f, :diff)))
                JR.lset(f, :x, JR.call(JR.lget(f, :tiledLayerUtil), :jm_keepOnMapX, [JR.lget(f, :tiledLayer), JR.lget(f, :x), JR.call(JR.lget(f, :ownerLayer), :jm_getWidth, [])]))
                JR.lset(f, :y, JR.call(JR.lget(f, :tiledLayerUtil), :jm_keepOnMapY, [JR.lget(f, :tiledLayer), JR.lget(f, :y), JR.call(JR.lget(f, :ownerLayer), :jm_getHeight, [])]))
                JR.call(JR.lget(f, :ownerLayer), :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(JR.lget(f, :ownerLayer), :jm_getZP, [])])
            end
            JR.call(JR.get(this, :layerPartialCellPositionsUtil), :jm_getAllDXY, [JR.lget(f, :basicGeographicMap), JR.lget(f, :unitLayer), 0, JR.lget(f, :diff), JR.lget(f, :partialPositionList)])
            if !JR.call(JR.lget(f, :dropCellPositionHistory), :jm_anyCellPositionWithDrop, [JR.lget(f, :partialPositionList)]) do
                JR.lset(f, :x, JR.call(JR.lget(f, :unitLayer), :jm_getXP, []))
                JR.lset(f, :y, JR.add(JR.call(JR.lget(f, :unitLayer), :jm_getYP, []), JR.lget(f, :diff)))
                JR.lset(f, :x, JR.call(JR.lget(f, :tiledLayerUtil), :jm_keepOnMapX, [JR.lget(f, :tiledLayer), JR.lget(f, :x), JR.call(JR.lget(f, :unitLayer), :jm_getWidth, [])]))
                JR.lset(f, :y, JR.call(JR.lget(f, :tiledLayerUtil), :jm_keepOnMapY, [JR.lget(f, :tiledLayer), JR.lget(f, :y), JR.call(JR.lget(f, :unitLayer), :jm_getHeight, [])]))
                JR.call(JR.lget(f, :unitLayer), :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(JR.lget(f, :unitLayer), :jm_getZP, [])])
            end
        end
    end)
  end
end


