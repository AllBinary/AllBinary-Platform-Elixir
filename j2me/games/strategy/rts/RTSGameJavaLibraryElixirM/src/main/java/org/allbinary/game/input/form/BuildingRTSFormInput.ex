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

  def jrc(), do: 1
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
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :dropCellPositionHistory, DropCellPositionHistory.jm_getInstance())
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
        RTSFormInput.jinit(this, p_groupInterface)
        BuildingRTSFormInput.jinitfields(this)
        JR.put(this, :isUnitProducer, p_isUnitProducer)
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        JR.rput(this, :buildOnPathGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :BUILD_ON_PATH), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :spotTakenGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :SPOT_TAKEN), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :selectBuildSpotGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :SELECT_BUILD_SPOT), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :roadCollisionGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :ROAD_COLLISION), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :noMoneyGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NO_MONEY), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :buildingCollisionGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :BUILDING_COLLISION), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :structureToCloseCollisionGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :STRUCTURE_TO_CLOSE), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :buildingGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :BUILDING), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :mapEdgeGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :MAP_EDGE), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSFormInput, :jm_setAllBinaryGameLayerManager, [this, p_allBinaryGameLayerManager])
        l_geographicMapCompositeInterface = p_allBinaryGameLayerManager
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        JR.call(JR.get(this, :buildOnPathGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :spotTakenGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :selectBuildSpotGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :roadCollisionGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :noMoneyGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :buildingCollisionGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :structureToCloseCollisionGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :buildingGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :mapEdgeGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_processGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSFormInput, :jm_process, [this, p_layerManager])
        JR.call(this, :jm_buildFromMotionInput, [p_rtsPlayerLayerInterface, p_layerManager, p_item, p_itemIndex])
    end)
  end

  def jm_processGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processGameSpecific, [this, a1, a2, a3, a4, a5])


  def jm_isPositionBlocked(this) do
    _ = this
    JR.call(JR.get(this, :dropCellPositionHistory), :jm_isCellPositionWithDrop, [JR.call(this, :jm_getSelectedGeographicCellPosition, [])])
  end


  def jm_isDemoLocked(this, p_item) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_factoryItem = p_item
        l_layerInterfaceFactoryInterface = JR.call(l_factoryItem, :jm_getLayerInterfaceFactoryInterface, [])
        if (JR.call(LockedUtil.jm_getInstance(), :jm_isLocked, []) && JR.call(l_layerInterfaceFactoryInterface, :jm_isDemoLocked, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_buildFromMotionInput(this, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, "buildFromMotionInput"])
        if (p_layerManager == nil) do
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
        l_geographicMapCompositeInterface = p_layerManager
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        if __MODULE__.jm_isDemoLocked(this, p_item) do
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
            JR.call(LockedFeatureNotificationUtil.jm_getInstance(), :jm_fireWithColor, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
            throw({:jreturn, nil})
        end
        l_geographicMapCellPosition = JR.call(this, :jm_getSelectedGeographicCellPosition, [])
        if (l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            if !JR.call(this, :jm_isPositionBlocked, []) do
                l_geographicMapCellType = JR.call(l_geographicMapInterface, :jm_getCellTypeAt, [l_geographicMapCellPosition])
                l_raceTrackGeographicMapCellTypeFactory = JR.call(l_geographicMapInterface, :jm_getGeographicMapCellTypeFactory, [])
                if !JR.call(l_raceTrackGeographicMapCellTypeFactory, :jm_isPath, [l_geographicMapCellType]) do
                    if (JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), p_itemIndex) == CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
                        JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), p_itemIndex, JR.call(this, :jm_getInstance, [p_layerManager, p_item, l_geographicMapCellPosition]))
                    else
                        l_positionedLayer = JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), p_itemIndex)
                        l_cellPoint = JR.call(l_geographicMapCellPosition, :jm_getPoint, [])
                        JR.call(l_positionedLayer, :jm_setPosition, [JR.call(l_cellPoint, :jm_getX, []), JR.call(l_cellPoint, :jm_getY, []), JR.call(l_cellPoint, :jm_getZ, [])])
                        JR.call(JR.get(l_positionedLayer, :geographicMapCellPositionAreaBase), :jm_update, [l_geographicMapInterface])
                    end
                    l_rtsLayer = JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), p_itemIndex)
                    JR.call(this, :jm_attemptBuild, [p_rtsPlayerLayerInterface, p_layerManager, l_rtsLayer, p_itemIndex])
                else
                    JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
                    if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                        JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :buildOnPathGameNotificationEvent)])
                    end
                end
            else
                JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
                if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :spotTakenGameNotificationEvent)])
                end
            end
        else
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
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
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Layer: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_layerInterface])]), :jm_toString, []), this, "attemptBuild"])
        l_geographicMapCellPositionArea = JR.get(p_layerInterface, :geographicMapCellPositionAreaBase)
        l_occupyList = JR.call(l_geographicMapCellPositionArea, :jm_getOccupyingGeographicMapCellPositionList, [])
        if !JR.call(this, :jm_isBuildAttemptValid, [p_rtsPlayerLayerInterface, p_layerInterface]) do
            throw({:jreturn, false})
        end
        JR.lset(f, :geographicMapCellType, nil)
        (jloop_n92454 = fn jloop_n92454, l_index ->
          if (l_index >= 0) do
            l_geographicMapCompositeInterface = p_layerManager
            l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
            JR.lset(f, :geographicMapCellType, JR.call(l_geographicMapInterface, :jm_getCellTypeAt, [JR.call(l_occupyList, :jm_get, [l_index])]))
            l_raceTrackGeographicMapCellTypeFactory = JR.call(l_geographicMapInterface, :jm_getGeographicMapCellTypeFactory, [])
            if JR.call(l_raceTrackGeographicMapCellTypeFactory, :jm_isPath, [JR.lget(f, :geographicMapCellType)]) do
                JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
                if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :roadCollisionGameNotificationEvent)])
                end
                throw({:jreturn, false})
            end
            jloop_n92454.(jloop_n92454, JR.int32(l_index - 1))
          end
        end
        jloop_n92454.(jloop_n92454, JR.int32(JR.call(l_occupyList, :jm_size, []) - 1)))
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
            JR.call(l_capital, :jm_removeMoney, [l_cost])
            JR.call(this, :jm_add, [p_rtsPlayerLayerInterface, p_layerManager, p_layerInterface])
            throw({:jreturn, true})
        else
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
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
      _ = nil
        l_geographicMapCellPositionArea = JR.get(p_layerInterface, :geographicMapCellPositionAreaBase)
        l_occupyList = JR.call(l_geographicMapCellPositionArea, :jm_getOccupyingGeographicMapCellPositionList, [])
        if JR.call(JR.get(this, :dropCellPositionHistory), :jm_anyCellPositionWithDrop, [l_occupyList]) do
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :buildingCollisionGameNotificationEvent)])
            end
            throw({:jreturn, false})
        end
        if (JR.get(this, :isUnitProducer) && JR.call(JR.get(this, :dropCellPositionHistory), :jm_anyCellPositionWithDrop, [JR.call(l_geographicMapCellPositionArea, :jm_getSurroundingGeographicMapCellPositionList, [])])) do
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :structureToCloseCollisionGameNotificationEvent)])
            end
            throw({:jreturn, false})
        else
            if __MODULE__.jm_isSurroundingCellsOffMap(this, p_layerInterface) do
                JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
                if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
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
      _ = nil
        l_geographicMapCellPositionArea = JR.get(p_layerInterface, :geographicMapCellPositionAreaBase)
        l_occupyList = JR.call(l_geographicMapCellPositionArea, :jm_getOccupyingGeographicMapCellPositionList, [])
        JR.call(JR.get(this, :dropCellPositionHistory), :jm_addAll, [l_occupyList, p_layerInterface])
        l_rtsPlayerGameInput = JR.call(p_rtsPlayerLayerInterface, :jm_getPlayerGameInput, [])
        JR.call(l_rtsPlayerGameInput, :jm_setSelectedRTSLayer, [p_layerInterface, JR.call(this, :jm_getSelectedGeographicCellPosition, [])])
        JR.call(p_layerManager, :jm_append, [p_layerInterface])
        JR.call(p_rtsPlayerLayerInterface, :jm_add, [BuildingSound.jm_getInstance()])
        if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
            JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :buildingGameNotificationEvent)])
        end
    end)
  end


  def jm_isSurroundingCellsOffMap(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_geographicMapCellPositionArea = JR.get(p_layerInterface, :geographicMapCellPositionAreaBase)
        l_occupyList = JR.call(l_geographicMapCellPositionArea, :jm_getOccupyingGeographicMapCellPositionList, [])
        l_surroundList = JR.call(l_geographicMapCellPositionArea, :jm_getSurroundingGeographicMapCellPositionList, [])
        l_occupySize = JR.call(l_occupyList, :jm_size, [])
        l_surroundSize = JR.call(l_surroundList, :jm_size, [])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["occupySize: "])
        JR.call(l_stringBuffer, :jm_appendint, [l_occupySize])
        JR.call(l_stringBuffer, :jm_append, [" surroundSize: "])
        JR.call(l_stringBuffer, :jm_appendint, [l_surroundSize])
        JR.call(l_stringBuffer, :jm_append, [" surroundList: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [l_surroundList])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "isSurroundingCellsOffMap"])
        JR.lset(f, :isSurroundOffMap, false)
        if ((l_occupySize == 1) && (l_surroundSize != 8)) do
            JR.lset(f, :isSurroundOffMap, true)
        else
            if ((l_occupySize == 4) && (l_surroundSize != 12)) do
            JR.lset(f, :isSurroundOffMap, true)
        end
        end
        if ((l_occupySize == 0) || JR.lget(f, :isSurroundOffMap)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end
end


