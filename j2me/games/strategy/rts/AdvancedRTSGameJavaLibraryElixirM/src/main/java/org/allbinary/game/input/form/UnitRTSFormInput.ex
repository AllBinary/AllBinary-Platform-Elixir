# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.input.form

defmodule UnitRTSFormInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RTSFormInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(_), do: nil

def jstatic_DECAL_ID(), do: JR.static_get(__MODULE__, :DECAL_ID, fn -> nil end)
  def jstatic_set_DECAL_ID(value), do: JR.static_put(__MODULE__, :DECAL_ID, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DECAL_ID, fn -> jstatic_set_DECAL_ID(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [23])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :noMoneyGameNotificationEvent, nil)
    JR.put(this, :newUnitGameNotificationEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_groupInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_groupInterface)
    this
  end

  def jinit(this, p_groupInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RTSFormInput.jinit(this, p_groupInterface)
        UnitRTSFormInput.jinitfields(this)
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        JR.rput(this, :noMoneyGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NO_MONEY), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :newUnitGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NEW_UNIT), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.call(JR.call(this, :jm_getHashtable, []), :jm_put, [WorkWaypoint.jstatic_ID(), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [50])])
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSFormInput, :jm_setAllBinaryGameLayerManager, [this, p_allBinaryGameLayerManager])
        l_geographicMapCompositeInterface = p_allBinaryGameLayerManager
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        JR.call(JR.get(this, :noMoneyGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :newUnitGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_processGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSFormInput, :jm_process, [this, p_layerManager])
        l_associatedRtsLayer2 = p_associatedRtsLayer
        l_geographicMapCellPositionArea = JR.get(l_associatedRtsLayer2, :geographicMapCellPositionAreaBase)
        l_geographicMapCellPosition = JR.call(l_geographicMapCellPositionArea, :jm_getNextSurroundingGeographicMapCellPosition, [])
        JR.call(JR.call(this, :jm_getHashtable, []), :jm_put, [Layer.jstatic_ID(), p_associatedRtsLayer])
        JR.call(JR.call(this, :jm_getHashtable, []), :jm_put, [UnitRTSFormInput.jstatic_DECAL_ID(), JR.call((p_rtsPlayerLayerInterface), :jm_getDecalBasicColor, [])])
        if (JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), p_itemIndex) == CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), p_itemIndex, JR.call(this, :jm_getInstance, [p_layerManager, p_item, l_geographicMapCellPosition]))
        else
            l_selectedCellPoint = JR.call(l_geographicMapCellPosition, :jm_getPoint, [])
            l_positionedLayer = JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), p_itemIndex)
            JR.call(l_positionedLayer, :jm_setPosition, [JR.call(l_selectedCellPoint, :jm_getX, []), JR.call(l_selectedCellPoint, :jm_getY, []), JR.call(l_positionedLayer, :jm_getZP, [])])
            l_geographicMapCompositeInterface = JR.get(l_positionedLayer, :allBinaryGameLayerManagerP)
            l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
            JR.call(JR.get(l_positionedLayer, :geographicMapCellPositionAreaBase), :jm_update, [l_geographicMapInterface])
        end
        l_cellPoint = JR.call(l_geographicMapCellPosition, :jm_getMidPoint, [])
        l_rtsLayer = JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), p_itemIndex)
        JR.call(l_rtsLayer, :jm_setPosition, [JR.int32(JR.call(l_cellPoint, :jm_getX, []) - JR.call(l_rtsLayer, :jm_getHalfWidth, [])), JR.int32(JR.call(l_cellPoint, :jm_getY, []) - JR.call(l_rtsLayer, :jm_getHalfHeight, [])), JR.call(l_rtsLayer, :jm_getZP, [])])
        __MODULE__.jm_attemptBuild(this, l_associatedRtsLayer2, p_rtsPlayerLayerInterface, p_layerManager, l_rtsLayer, p_itemIndex)
    end)
  end

  def jm_processGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processGameSpecific, [this, a1, a2, a3, a4, a5])


  def jm_attemptBuild(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_layerInterface, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_cost = JR.call(p_layerInterface, :jm_getCost, [])
        l_capital = JR.call(p_rtsPlayerLayerInterface, :jm_getCapital, [])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Trying to Build: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_layerInterface, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" for: $"])
        JR.call(l_stringBuffer, :jm_appendint, [l_cost])
        JR.call(l_stringBuffer, :jm_append, [" with "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(l_capital, :jm_getTotalMoney, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "attemptBuild"])
        if (l_cost <= JR.call(l_capital, :jm_getTotalMoney, [])) do
            JR.call(p_layerInterface, :jm_construct, [p_rtsPlayerLayerInterface])
            JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), p_itemIndex, CollidableDestroyableDamageableLayer.jm_getNullInstance())
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [BuildingSound.jm_getInstance()])
            JR.call(l_capital, :jm_removeMoney, [l_cost])
            JR.call(AssignWaypointsUtil.jm_getInstance(), :jm_set, [p_layerInterface, p_associatedRtsLayer])
            JR.call(p_layerManager, :jm_appendAt, [p_layerInterface, PlayersSingletonFactory.jstatic_total()])
            l_advancedRTSPlayerLayerInterface = p_rtsPlayerLayerInterface
            l_advancedPlayerOwnedRTSLayers = JR.call(l_advancedRTSPlayerLayerInterface, :jm_getAdvancedPlayerOwnedRTSLayers, [])
            JR.call(l_advancedPlayerOwnedRTSLayers, :jm_addUnit, [p_layerInterface])
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :newUnitGameNotificationEvent)])
            end
        else
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :noMoneyGameNotificationEvent)])
            end
        end
    end)
  end

  def jm_attemptBuild(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_attemptBuild, [this, a1, a2, a3, a4, a5])
end


