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

  def jrc(), do: 1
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
        JR.rput(this, :layerPartialCellPositionsUtil, LayerPartialCellPositionsUtil.jm_getInstance())
        JR.rput(this, :simpleSteeringVisitor, SimpleSteeringVisitor.jnew(this))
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
        CollidableRTSBehavior.jinit(this, p_collidable)
        CollidableUnitBehavior.jinitfields(this)
    end)
  end


  def jm_collideNone(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_chase(this, p_ownerLayer, p_collidableInterfaceCompositeInterface)
        l_rtsLayer = p_collidableInterfaceCompositeInterface
        if (JR.call(l_rtsLayer, :jm_getType, []) == UnitLayer.jm_getStaticType()) do
            JR.call(this, :jm_collideUnit, [p_ownerLayer, l_rtsLayer])
        end
    end)
  end


  def jm_steer(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ownerUnitLayer = p_ownerLayer
        l_unitLayer = p_collidableInterfaceCompositeInterface
        l_angleInfo2 = JR.call(JR.call(l_unitLayer, :jm_getRotationAnimationInterface, []), :jm_getAngleInfoP, [])
        l_angleInfo = JR.call(JR.call(l_ownerUnitLayer, :jm_getRotationAnimationInterface, []), :jm_getAngleInfoP, [])
        l_angle = JR.int32(JR.call(l_angleInfo, :jm_getAngle, []) - JR.call(l_angleInfo2, :jm_getAngle, []))
        if ((l_angle < 90) || (l_angle > 270)) do
            throw({:jreturn, true})
        else
            if ((l_angle >= 90) || (l_angle <= 270)) do
            JR.call(JR.call(l_ownerUnitLayer, :jm_getGameKeyEventList, []), :jm_add, [JR.call(GameKeyEventFactory.jm_getInstance(), :jm_getInstanceForKey, [l_ownerUnitLayer, MidpCanvas.jstatic_RIGHT()])])
            throw({:jreturn, false})
        end
        end
        throw({:jexception, JR.exception("Exception", "Error")})
    end)
  end


  def jm_chase(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rtsLayer = p_collidableInterfaceCompositeInterface
        if (JR.call(l_rtsLayer, :jm_getType, []) == UnitLayer.jm_getStaticType()) do
            if !JR.call(JR.call(JR.get(this, :simpleSteeringVisitor), :jm_getList, []), :jm_contains, [p_collidableInterfaceCompositeInterface]) do
                JR.call(JR.call(JR.get(this, :simpleSteeringVisitor), :jm_getList, []), :jm_add, [p_collidableInterfaceCompositeInterface])
            end
            l_ownerUnitLayer = p_ownerLayer
            l_list = JR.call(JR.call(l_ownerUnitLayer, :jm_getUnitWaypointBehavior, []), :jm_getSteeringVisitorList, [])
            if !JR.call(l_list, :jm_contains, [JR.get(this, :simpleSteeringVisitor)]) do
                JR.call(l_list, :jm_add, [JR.get(this, :simpleSteeringVisitor)])
            end
        end
    end)
  end


  def jm_collideUnit(this, p_ownerLayer, p_unitLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_ownerUnitLayer = p_ownerLayer
        l_partialPositionList = UnitLayer.jm_getPartialpositionlist()
        l_geographicMapCompositeInterface = JR.get(l_ownerUnitLayer, :allBinaryGameLayerManagerP)
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        l_basicGeographicMap = l_geographicMapInterface
        l_dropCellPositionHistory = DropCellPositionHistory.jm_getInstance()
        l_tiledLayerUtil = TiledLayerUtil.jm_getInstance()
        l_tiledLayer = JR.call(l_basicGeographicMap, :jm_getAllBinaryTiledLayer, [])
        if ((JR.call(p_ownerLayer, :jm_getXP, []) < JR.call(p_unitLayer, :jm_getXP, [])) && (JR.call(p_ownerLayer, :jm_getX2, []) > JR.call(p_unitLayer, :jm_getXP, []))) do
            JR.lset(f, :diff, JR.int32(JR.call(p_ownerLayer, :jm_getWidth, []) + 1))
            JR.call(JR.get(this, :layerPartialCellPositionsUtil), :jm_getAllDXY, [l_basicGeographicMap, p_ownerLayer, JR.int32(-JR.lget(f, :diff)), 0, l_partialPositionList])
            if !JR.call(l_dropCellPositionHistory, :jm_anyCellPositionWithDrop, [l_partialPositionList]) do
                JR.lset(f, :x, JR.int32(JR.call(p_unitLayer, :jm_getXP, []) - JR.lget(f, :diff)))
                JR.lset(f, :y, JR.call(p_ownerLayer, :jm_getYP, []))
                JR.lset(f, :x, JR.call(l_tiledLayerUtil, :jm_keepOnMapX, [l_tiledLayer, JR.lget(f, :x), JR.call(p_ownerLayer, :jm_getWidth, [])]))
                JR.lset(f, :y, JR.call(l_tiledLayerUtil, :jm_keepOnMapY, [l_tiledLayer, JR.lget(f, :y), JR.call(p_ownerLayer, :jm_getHeight, [])]))
                JR.call(p_ownerLayer, :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(p_ownerLayer, :jm_getZP, [])])
            end
            JR.call(JR.get(this, :layerPartialCellPositionsUtil), :jm_getAllDXY, [l_basicGeographicMap, p_unitLayer, JR.lget(f, :diff), 0, l_partialPositionList])
            if !JR.call(l_dropCellPositionHistory, :jm_anyCellPositionWithDrop, [l_partialPositionList]) do
                JR.lset(f, :x, JR.int32(JR.call(p_unitLayer, :jm_getXP, []) + JR.lget(f, :diff)))
                JR.lset(f, :y, JR.call(p_unitLayer, :jm_getYP, []))
                JR.lset(f, :x, JR.call(l_tiledLayerUtil, :jm_keepOnMapX, [l_tiledLayer, JR.lget(f, :x), JR.call(p_unitLayer, :jm_getWidth, [])]))
                JR.lset(f, :y, JR.call(l_tiledLayerUtil, :jm_keepOnMapY, [l_tiledLayer, JR.lget(f, :y), JR.call(p_unitLayer, :jm_getHeight, [])]))
                JR.call(p_unitLayer, :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(p_unitLayer, :jm_getZP, [])])
            end
        end
        if ((JR.call(p_ownerLayer, :jm_getYP, []) < JR.call(p_unitLayer, :jm_getYP, [])) && (JR.call(p_ownerLayer, :jm_getY2, []) > JR.call(p_unitLayer, :jm_getYP, []))) do
            JR.lset(f, :diff, JR.int32(JR.call(p_ownerLayer, :jm_getHeight, []) + 1))
            JR.call(JR.get(this, :layerPartialCellPositionsUtil), :jm_getAllDXY, [l_basicGeographicMap, p_ownerLayer, 0, JR.int32(-JR.lget(f, :diff)), l_partialPositionList])
            if !JR.call(l_dropCellPositionHistory, :jm_anyCellPositionWithDrop, [l_partialPositionList]) do
                JR.lset(f, :x, JR.call(p_ownerLayer, :jm_getXP, []))
                JR.lset(f, :y, JR.int32(JR.call(p_unitLayer, :jm_getYP, []) - JR.lget(f, :diff)))
                JR.lset(f, :x, JR.call(l_tiledLayerUtil, :jm_keepOnMapX, [l_tiledLayer, JR.lget(f, :x), JR.call(p_ownerLayer, :jm_getWidth, [])]))
                JR.lset(f, :y, JR.call(l_tiledLayerUtil, :jm_keepOnMapY, [l_tiledLayer, JR.lget(f, :y), JR.call(p_ownerLayer, :jm_getHeight, [])]))
                JR.call(p_ownerLayer, :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(p_ownerLayer, :jm_getZP, [])])
            end
            JR.call(JR.get(this, :layerPartialCellPositionsUtil), :jm_getAllDXY, [l_basicGeographicMap, p_unitLayer, 0, JR.lget(f, :diff), l_partialPositionList])
            if !JR.call(l_dropCellPositionHistory, :jm_anyCellPositionWithDrop, [l_partialPositionList]) do
                JR.lset(f, :x, JR.call(p_unitLayer, :jm_getXP, []))
                JR.lset(f, :y, JR.int32(JR.call(p_unitLayer, :jm_getYP, []) + JR.lget(f, :diff)))
                JR.lset(f, :x, JR.call(l_tiledLayerUtil, :jm_keepOnMapX, [l_tiledLayer, JR.lget(f, :x), JR.call(p_unitLayer, :jm_getWidth, [])]))
                JR.lset(f, :y, JR.call(l_tiledLayerUtil, :jm_keepOnMapY, [l_tiledLayer, JR.lget(f, :y), JR.call(p_unitLayer, :jm_getHeight, [])]))
                JR.call(p_unitLayer, :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(p_unitLayer, :jm_getZP, [])])
            end
        end
    end)
  end
end


