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
# package org.allbinary.game.input.form

defmodule BuildingRTSFormInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RTSFormInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_isDemoLocked), do: ABCustomItem
  def jparam_type(:jm_isSurroundingCellsOffMap), do: RTSLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :isUnitProducer, false)
    JR.put(this, :buildOnPathGameNotificationEvent, nil)
    JR.put(this, :spotTakenGameNotificationEvent, nil)
    JR.put(this, :selectBuildSpotGameNotificationEvent, nil)
    JR.put(this, :roadCollisionGameNotificationEvent, nil)
    JR.put(this, :noMoneyGameNotificationEvent, nil)
    JR.put(this, :buildingCollisionGameNotificationEvent, nil)
    JR.put(this, :structureToCloseCollisionGameNotificationEvent, nil)
    JR.put(this, :buildingGameNotificationEvent, nil)
    JR.put(this, :mapEdgeGameNotificationEvent, nil)
    JR.put(this, :dropCellPositionHistory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        JR.put(this, :dropCellPositionHistory, DropCellPositionHistory.jm_getInstance())
    nil
  end


  def jnew(p_groupInterface, p_isUnitProducer) when is_boolean(p_isUnitProducer) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_groupInterface, p_isUnitProducer)
    this
  end

  def jinit(this, p_groupInterface, p_isUnitProducer) when is_boolean(p_isUnitProducer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :groupInterface, p_groupInterface)
      JR.lset(f, :isUnitProducer, p_isUnitProducer)
        RTSFormInput.jinit(this, JR.lget(f, :groupInterface))
        BuildingRTSFormInput.jinitfields(this)
        JR.put(this, :isUnitProducer, JR.lget(f, :isUnitProducer))
        JR.lset(f, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.lset(f, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.put(this, :buildOnPathGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :BUILD_ON_PATH), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :spotTakenGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :SPOT_TAKEN), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :selectBuildSpotGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :SELECT_BUILD_SPOT), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :roadCollisionGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :ROAD_COLLISION), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :noMoneyGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NO_MONEY), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :buildingCollisionGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :BUILDING_COLLISION), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :structureToCloseCollisionGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :STRUCTURE_TO_CLOSE), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :buildingGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :BUILDING), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :mapEdgeGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :MAP_EDGE), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        JR.scall(RTSFormInput, :jm_setAllBinaryGameLayerManager, [this, JR.lget(f, :allBinaryGameLayerManager)])
        JR.lset(f, :geographicMapCompositeInterface, JR.lget(f, :allBinaryGameLayerManager))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.call(JR.get(this, :buildOnPathGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :spotTakenGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :selectBuildSpotGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :roadCollisionGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :noMoneyGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :buildingCollisionGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :structureToCloseCollisionGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :buildingGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :mapEdgeGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_processGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedRtsLayer, p_associatedRtsLayer)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :item, p_item)
      JR.lset(f, :itemIndex, p_itemIndex)
        JR.scall(RTSFormInput, :jm_process, [this, JR.lget(f, :layerManager)])
        JR.call(this, :jm_buildFromMotionInput, [JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :item), JR.lget(f, :itemIndex)])
    end)
  end

  def jm_processGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processGameSpecific, [this, a1, a2, a3, a4, a5])


  def jm_isPositionBlocked(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :dropCellPositionHistory), :jm_isCellPositionWithDrop, [JR.call(this, :jm_getSelectedGeographicCellPosition, [])])})
    end)
  end


  def jm_isDemoLocked(this, p_item) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :item, p_item)
        JR.lset(f, :factoryItem, JR.lget(f, :item))
        JR.lset(f, :layerInterfaceFactoryInterface, JR.call(JR.lget(f, :factoryItem), :jm_getLayerInterfaceFactoryInterface, []))
        if (JR.call(LockedUtil.jm_getInstance(), :jm_isLocked, []) && JR.call(JR.lget(f, :layerInterfaceFactoryInterface), :jm_isDemoLocked, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_buildFromMotionInput(this, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :item, p_item)
      JR.lset(f, :itemIndex, p_itemIndex)
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :START), this, "buildFromMotionInput"])
        if (JR.lget(f, :layerManager) == nil) do
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
        JR.lset(f, :geographicMapCompositeInterface, JR.lget(f, :layerManager))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        if JR.call(this, :jm_isDemoLocked, [JR.lget(f, :item)]) do
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
            JR.call(LockedFeatureNotificationUtil.jm_getInstance(), :jm_fireWithColor, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
            throw({:jreturn, nil})
        end
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getSelectedGeographicCellPosition, []))
        if (JR.lget(f, :geographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            if !JR.call(this, :jm_isPositionBlocked, []) do
                JR.lset(f, :geographicMapCellType, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellTypeAt, [JR.lget(f, :geographicMapCellPosition)]))
                JR.lset(f, :raceTrackGeographicMapCellTypeFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellTypeFactory, []))
                if !JR.call(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :jm_isPath, [JR.lget(f, :geographicMapCellType)]) do
                    if (JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex)) == CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
                        JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex), JR.call(this, :jm_getInstance, [JR.lget(f, :layerManager), JR.lget(f, :item), JR.lget(f, :geographicMapCellPosition)]))
                    else
                        JR.lset(f, :positionedLayer, JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex)))
                        JR.lset(f, :cellPoint, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getPoint, []))
                        JR.call(JR.lget(f, :positionedLayer), :jm_setPosition, [JR.call(JR.lget(f, :cellPoint), :jm_getX, []), JR.call(JR.lget(f, :cellPoint), :jm_getY, []), JR.call(JR.lget(f, :cellPoint), :jm_getZ, [])])
                        JR.call(JR.get(JR.lget(f, :positionedLayer), :geographicMapCellPositionAreaBase), :jm_update, [JR.lget(f, :geographicMapInterface)])
                    end
                    JR.lset(f, :rtsLayer, JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex)))
                    JR.call(this, :jm_attemptBuild, [JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :rtsLayer), JR.lget(f, :itemIndex)])
                else
                    JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
                    if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                        JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :buildOnPathGameNotificationEvent)])
                    end
                end
            else
                JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
                if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :spotTakenGameNotificationEvent)])
                end
            end
        else
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :selectBuildSpotGameNotificationEvent)])
            end
        end
    end)
  end

  def jm_buildFromMotionInput(this, a1, a2, a3, a4), do: JR.scall(RTSFormInput, :jm_buildFromMotionInput, [this, a1, a2, a3, a4])


  def jm_attemptBuild(this, p_rtsPlayerLayerInterface, p_layerManager, p_layerInterface, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :itemIndex, p_itemIndex)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Layer: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :layerInterface)])]), :jm_toString, []), this, "attemptBuild"])
        JR.lset(f, :geographicMapCellPositionArea, JR.get(JR.lget(f, :layerInterface), :geographicMapCellPositionAreaBase))
        JR.lset(f, :occupyList, JR.call(JR.lget(f, :geographicMapCellPositionArea), :jm_getOccupyingGeographicMapCellPositionList, []))
        if !JR.call(this, :jm_isBuildAttemptValid, [JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerInterface)]) do
            throw({:jreturn, false})
        end
        JR.lset(f, :geographicMapCellType, nil)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :occupyList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :geographicMapCompositeInterface, JR.lget(f, :layerManager))
            JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
            JR.lset(f, :geographicMapCellType, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellTypeAt, [JR.call(JR.lget(f, :occupyList), :jm_get, [JR.lget(f, :index)])]))
            JR.lset(f, :raceTrackGeographicMapCellTypeFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellTypeFactory, []))
            if JR.call(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :jm_isPath, [JR.lget(f, :geographicMapCellType)]) do
                JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
                if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :roadCollisionGameNotificationEvent)])
                end
                throw({:jreturn, false})
            end
        end)
        JR.lset(f, :cost, JR.call(JR.lget(f, :layerInterface), :jm_getCost, []))
        JR.lset(f, :capital, JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_getCapital, []))
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Trying to Build: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :layerInterface), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" for: $"])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :cost)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" with "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :capital), :jm_getTotalMoney, []))])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "attemptBuild"])
        if (JR.lget(f, :cost) <= JR.call(JR.lget(f, :capital), :jm_getTotalMoney, [])) do
            JR.call(JR.lget(f, :layerInterface), :jm_construct, [JR.lget(f, :rtsPlayerLayerInterface)])
            JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex), CollidableDestroyableDamageableLayer.jm_getNullInstance())
            JR.call(JR.lget(f, :capital), :jm_removeMoney, [JR.lget(f, :cost)])
            JR.call(this, :jm_add, [JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :layerInterface)])
            throw({:jreturn, true})
        else
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :noMoneyGameNotificationEvent)])
            end
            throw({:jreturn, false})
        end
    end)
  end

  def jm_attemptBuild(this, a1, a2, a3, a4), do: JR.scall(RTSFormInput, :jm_attemptBuild, [this, a1, a2, a3, a4])


  def jm_isBuildAttemptValid(this, p_rtsPlayerLayerInterface, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.lset(f, :geographicMapCellPositionArea, JR.get(JR.lget(f, :layerInterface), :geographicMapCellPositionAreaBase))
        JR.lset(f, :occupyList, JR.call(JR.lget(f, :geographicMapCellPositionArea), :jm_getOccupyingGeographicMapCellPositionList, []))
        if JR.call(JR.get(this, :dropCellPositionHistory), :jm_anyCellPositionWithDrop, [JR.lget(f, :occupyList)]) do
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :buildingCollisionGameNotificationEvent)])
            end
            throw({:jreturn, false})
        end
        if (JR.get(this, :isUnitProducer) && JR.call(JR.get(this, :dropCellPositionHistory), :jm_anyCellPositionWithDrop, [JR.call(JR.lget(f, :geographicMapCellPositionArea), :jm_getSurroundingGeographicMapCellPositionList, [])])) do
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :structureToCloseCollisionGameNotificationEvent)])
            end
            throw({:jreturn, false})
        else
            if JR.call(this, :jm_isSurroundingCellsOffMap, [JR.lget(f, :layerInterface)]) do
                JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
                if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :mapEdgeGameNotificationEvent)])
                end
                throw({:jreturn, false})
            end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_add(this, p_rtsPlayerLayerInterface, p_layerManager, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.lset(f, :geographicMapCellPositionArea, JR.get(JR.lget(f, :layerInterface), :geographicMapCellPositionAreaBase))
        JR.lset(f, :occupyList, JR.call(JR.lget(f, :geographicMapCellPositionArea), :jm_getOccupyingGeographicMapCellPositionList, []))
        JR.call(JR.get(this, :dropCellPositionHistory), :jm_addAll, [JR.lget(f, :occupyList), JR.lget(f, :layerInterface)])
        JR.lset(f, :rtsPlayerGameInput, JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_getPlayerGameInput, []))
        JR.call(JR.lget(f, :rtsPlayerGameInput), :jm_setSelectedRTSLayer, [JR.lget(f, :layerInterface), JR.call(this, :jm_getSelectedGeographicCellPosition, [])])
        JR.call(JR.lget(f, :layerManager), :jm_append, [JR.lget(f, :layerInterface)])
        JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [BuildingSound.jm_getInstance()])
        if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
            JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :buildingGameNotificationEvent)])
        end
    end)
  end


  def jm_isSurroundingCellsOffMap(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.lset(f, :geographicMapCellPositionArea, JR.get(JR.lget(f, :layerInterface), :geographicMapCellPositionAreaBase))
        JR.lset(f, :occupyList, JR.call(JR.lget(f, :geographicMapCellPositionArea), :jm_getOccupyingGeographicMapCellPositionList, []))
        JR.lset(f, :surroundList, JR.call(JR.lget(f, :geographicMapCellPositionArea), :jm_getSurroundingGeographicMapCellPositionList, []))
        JR.lset(f, :occupySize, JR.call(JR.lget(f, :occupyList), :jm_size, []))
        JR.lset(f, :surroundSize, JR.call(JR.lget(f, :surroundList), :jm_size, []))
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["occupySize: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :occupySize)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" surroundSize: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :surroundSize)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" surroundList: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :surroundList)])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "isSurroundingCellsOffMap"])
        JR.lset(f, :isSurroundOffMap, false)
        if ((JR.lget(f, :occupySize) == 1) && (JR.lget(f, :surroundSize) != 8)) do
            JR.lset(f, :isSurroundOffMap, true)
        else
            if ((JR.lget(f, :occupySize) == 4) && (JR.lget(f, :surroundSize) != 12)) do
            JR.lset(f, :isSurroundOffMap, true)
        end
        end
        if ((JR.lget(f, :occupySize) == 0) || JR.lget(f, :isSurroundOffMap)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end
end


