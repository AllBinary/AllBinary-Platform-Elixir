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
# package org.allbinary.game.input

defmodule HumanRTSPlayerGameInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RTSPlayerGameInput
  def jinterfaces(), do: [BaseMotionGestureEventListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_processDraggingMotionInput), do: AllBinaryLayerManager
  def jparam_type(:jm_processSelectionBoxMotionInput), do: AllBinaryLayerManager
  def jparam_type(:jm_processMotionInput), do: AllBinaryLayerManager
  def jparam_type(:jm_setSelectedRtsFormInput), do: RTSFormInput
  def jparam_type(:jm_updateFormForLayer), do: RTSLayer
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onScrolledMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_setSelectedRtsLayer), do: CollidableDestroyableDamageableLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :isDragging, false)
    JR.put(this, :gameStateFactory, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :PRESSED, nil)
    JR.put(this, :RELEASED, nil)
    JR.put(this, :touchButtonsBuilderFactory, nil)
    JR.put(this, :notYoursGameNotificationEvent, nil)
    JR.put(this, :selectedRtsLayer, nil)
    JR.put(this, :startPoint, nil)
    JR.put(this, :endPoint, nil)
    JR.put(this, :POSSIBLE, nil)
    JR.put(this, :AT, nil)
    JR.put(this, :METHOD, nil)
    JR.put(this, :ADDING, nil)
    JR.put(this, :SPACE, nil)
    JR.put(this, :multiSelectPaintable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :isDragging, false)
        JR.rput(this, :gameStateFactory, GameStateFactory.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :PRESSED, JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED))
        JR.rput(this, :RELEASED, JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED))
        
        
        JR.rput(this, :selectedRtsLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        JR.rput(this, :startPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
        JR.rput(this, :endPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
        JR.rput(this, :POSSIBLE, "Possible: ")
        JR.rput(this, :AT, "At: ")
        JR.rput(this, :METHOD, "makeSelection")
        JR.rput(this, :ADDING, "Adding: ")
        JR.rput(this, :SPACE, JR.get(CommonSeps.jm_getInstance(), :SPACE))
        JR.rput(this, :multiSelectPaintable, MultiSelectPaintable.jnew())
    nil
  end


  def jnew(p_gameCanvas, p_inputList, p_playerInputId, p_towerInfoPaintable, p_rtsPlayerLayerInterface, p_layerPositionFinderInterface, p_selectRTSLayerVisitorFactoryInterface, p_touchButtonsBuilderFactory) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameCanvas, p_inputList, p_playerInputId, p_towerInfoPaintable, p_rtsPlayerLayerInterface, p_layerPositionFinderInterface, p_selectRTSLayerVisitorFactoryInterface, p_touchButtonsBuilderFactory)
    this
  end

  def jinit(this, p_gameCanvas, p_inputList, p_playerInputId, p_towerInfoPaintable, p_rtsPlayerLayerInterface, p_layerPositionFinderInterface, p_selectRTSLayerVisitorFactoryInterface, p_touchButtonsBuilderFactory) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RTSPlayerGameInput.jinit(this, p_gameCanvas, p_inputList, p_playerInputId, p_towerInfoPaintable, p_rtsPlayerLayerInterface, p_layerPositionFinderInterface, p_selectRTSLayerVisitorFactoryInterface)
        HumanRTSPlayerGameInput.jinitfields(this)
        JR.rput(this, :touchButtonsBuilderFactory, p_touchButtonsBuilderFactory)
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        JR.rput(this, :notYoursGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NOT_YOURS), JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_addListenerInterface, [this])
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCompositeInterface = p_allBinaryGameLayerManager
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        JR.call(JR.get(this, :notYoursGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_processDraggingMotionInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_motionGestureEvent = JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_get, [JR.int32(JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_size, []) - 1)])
        l_motionGestureInput = JR.call(l_motionGestureEvent, :jm_getMotionGesture, [])
        l_rtsFormInput = JR.call(this, :jm_getSelectedRtsFormInput, [])
        if (l_motionGestureInput == JR.get(this, :PRESSED)) do
            JR.lset(f, :point, JR.call(l_motionGestureEvent, :jm_getCurrentPoint, []))
            if JR.call(JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getCurrentScrollSelectionForm, []), :jm_isInForm, [JR.lget(f, :point)]) do
                JR.put(this, :isDragging, JR.call(l_rtsFormInput, :jm_processSticky, [__MODULE__.jm_getSelectedRtsLayer(this), JR.call(this, :jm_getRtsPlayerLayerInterface, []), p_layerManager, JR.lget(f, :point)]))
            end
        else
            if (l_motionGestureInput == JR.get(this, :RELEASED)) do
            JR.lset(f, :point, JR.call(l_motionGestureEvent, :jm_getCurrentPoint, []))
            if JR.call(JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getCurrentScrollSelectionForm, []), :jm_isInForm, [JR.lget(f, :point)]) do
                JR.call(l_rtsFormInput, :jm_processAtPoint, [__MODULE__.jm_getSelectedRtsLayer(this), JR.call(this, :jm_getRtsPlayerLayerInterface, []), p_layerManager, JR.lget(f, :point)])
            else
                if JR.call(l_rtsFormInput, :jm_isStickyItemSelected, []) do
                l_previousRtsFormInput = l_rtsFormInput
                JR.call(this, :jm_select, [l_motionGestureEvent])
                JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_selectAllPreselected, [])
                JR.call(l_previousRtsFormInput, :jm_processAtPoint, [__MODULE__.jm_getSelectedRtsLayer(this), JR.call(this, :jm_getRtsPlayerLayerInterface, []), p_layerManager, JR.lget(f, :point)])
                JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_deselectAllPreselected, [])
            else
                JR.call(this, :jm_select, [l_motionGestureEvent])
            end
            end
            JR.call(l_rtsFormInput, :jm_setStickyItemSelected, [false])
            JR.call(l_rtsFormInput, :jm_setSelectedStickyItem, [ABCustomItem.jm_getNullInstance()])
            JR.call(l_rtsFormInput, :jm_setSelectedStickyItemIndex, [-1])
            throw({:jreturn, true})
        end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_makeSelection(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_rtsLayerList = JR.get(JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getPlayerOwnedRTSLayers, []), :rtsLayerList)
        JR.lset(f, :rectX1, JR.call(JR.get(this, :startPoint), :jm_getX, []))
        JR.lset(f, :rectY1, JR.call(JR.get(this, :startPoint), :jm_getY, []))
        JR.lset(f, :rectX2, JR.call(JR.get(this, :endPoint), :jm_getX, []))
        JR.lset(f, :rectY2, JR.call(JR.get(this, :endPoint), :jm_getY, []))
        if (JR.lget(f, :rectX1) > JR.lget(f, :rectX2)) do
            JR.lset(f, :rectX2, JR.lget(f, :rectX1))
            JR.lset(f, :rectX1, JR.call(JR.get(this, :endPoint), :jm_getX, []))
        end
        if (JR.lget(f, :rectY1) > JR.lget(f, :rectY2)) do
            JR.lset(f, :rectY2, JR.lget(f, :rectY1))
            JR.lset(f, :rectY1, JR.call(JR.get(this, :endPoint), :jm_getY, []))
        end
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :AT)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.lget(f, :rectX1)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPACE)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.lget(f, :rectY1)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPACE)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.lget(f, :rectX2)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPACE)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.lget(f, :rectY2)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :METHOD)])
        JR.lset(f, :rtsLayer, nil)
        (jloop_n101433 = fn jloop_n101433, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :rtsLayer, JR.call(l_rtsLayerList, :jm_get, [l_index]))
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            l_viewPosition = JR.call(JR.lget(f, :rtsLayer), :jm_getViewPosition, [])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :POSSIBLE)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.lget(f, :rtsLayer), :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPACE)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :AT)])
            JR.call(l_stringBuffer, :jm_appendint, [(JR.int32(JR.call(l_viewPosition, :jm_getX, []) + JR.call(JR.lget(f, :rtsLayer), :jm_getHalfWidth, [])))])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPACE)])
            JR.call(l_stringBuffer, :jm_appendint, [(JR.int32(JR.call(l_viewPosition, :jm_getY, []) + JR.call(JR.lget(f, :rtsLayer), :jm_getHalfHeight, [])))])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :METHOD)])
            if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.lget(f, :rectX1), JR.lget(f, :rectY1), JR.lget(f, :rectX2), JR.lget(f, :rectY2), JR.int32(JR.call(l_viewPosition, :jm_getX, []) + JR.call(JR.lget(f, :rtsLayer), :jm_getHalfWidth, [])), JR.int32(JR.call(l_viewPosition, :jm_getY, []) + JR.call(JR.lget(f, :rtsLayer), :jm_getHalfHeight, []))]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :ADDING)]), :jm_append, [JR.call(JR.lget(f, :rtsLayer), :jm_getName, [])]), :jm_toString, []), this, JR.get(this, :METHOD)])
                JR.call(JR.lget(f, :rtsLayer), :jm_select, [])
                JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_addSelectedRTSLayer, [JR.lget(f, :rtsLayer)])
            end
            jloop_n101433.(jloop_n101433, JR.int32(l_index - 1))
          end
        end
        jloop_n101433.(jloop_n101433, JR.int32(JR.call(l_rtsLayerList, :jm_size, []) - 1)))
        l_gameLayer = JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_getLastSelectedRtsLayer, [])
        if (l_gameLayer != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            l_lastRTSLayer = l_gameLayer
            if (JR.call(l_lastRTSLayer, :jm_getScrollSelectionForm, []) != ScrollSelectionForm.jm_getNullScrollSelectionForm()) do
                __MODULE__.jm_updateForm(this, JR.call(l_lastRTSLayer, :jm_getScrollSelectionForm, []), JR.call(l_lastRTSLayer, :jm_getRTSFormInput, []))
                __MODULE__.jm_setSelectedRtsLayer(this, l_lastRTSLayer)
            end
        end
        JR.call(this, :jm_updatePaintable, [])
    end)
  end


  def jm_processSelectionBoxMotionInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n102649 = fn jloop_n102649, l_index ->
          if (l_index >= 0) do
            l_motionGestureEvent = JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_get, [l_index])
            l_motionGestureInput = JR.call(l_motionGestureEvent, :jm_getMotionGesture, [])
            l_point = JR.call(l_motionGestureEvent, :jm_getCurrentPoint, [])
            if (l_motionGestureInput == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
                JR.rput(this, :startPoint, l_point)
                JR.rput(this, :endPoint, l_point)
            else
                if (l_motionGestureInput == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                JR.rput(this, :endPoint, l_point)
                __MODULE__.jm_makeSelection(this)
                JR.rput(this, :startPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
                JR.rput(this, :endPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
            else
                JR.rput(this, :endPoint, l_point)
            end
            end
            jloop_n102649.(jloop_n102649, JR.int32(l_index - 1))
          end
        end
        jloop_n102649.(jloop_n102649, JR.int32(JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_size, []) - 1)))
    end)
  end


  def jm_processMotionInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_size, []) > 0) do
            l_endDrag = __MODULE__.jm_processDraggingMotionInput(this, p_layerManager)
            if !JR.get(this, :isDragging) do
                __MODULE__.jm_processSelectionBoxMotionInput(this, p_layerManager)
            end
            if l_endDrag do
                JR.put(this, :isDragging, false)
            end
        end
        JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_clear, [])
    end)
  end


  def jm_setSelectedRtsFormInput(this, p_selectedRtsFormInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_selectedRtsFormInput])]), :jm_toString, []), this, "setSelectedRtsFormInput"])
        JR.scall(RTSPlayerGameInput, :jm_setSelectedRtsFormInput, [this, p_selectedRtsFormInput])
        __MODULE__.jm_setSelectedRtsLayer(this, CollidableDestroyableDamageableLayer.jm_getNullInstance())
    end)
  end


  def jm_updateFormForLayer(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_scrollSelectionForm = JR.call(p_rtsLayer, :jm_getScrollSelectionForm, [])
        if ((l_scrollSelectionForm != ScrollSelectionForm.jm_getNullScrollSelectionForm()) && (JR.aget(JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getGroupInterface, []), 0) == JR.aget(JR.call(p_rtsLayer, :jm_getGroupInterface, []), 0))) do
            __MODULE__.jm_updateForm(this, l_scrollSelectionForm, JR.call(p_rtsLayer, :jm_getRTSFormInput, []))
            JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_setSelectedRTSLayer, [CollidableDestroyableDamageableLayer.jm_getNullInstance()])
            __MODULE__.jm_setSelectedRtsLayer(this, p_rtsLayer)
        else
            JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_setCurrentScrollSelectionForm, [JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getBuildingScrollSelectionForm, [])])
            JR.call(this, :jm_setSelectedRtsFormInput, [JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getRTSFormInput, [])])
            JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_setSelectedRTSLayer, [CollidableDestroyableDamageableLayer.jm_getNullInstance()])
        end
    end)
  end


  def jm_updateForm(this, p_scrollSelectionForm, p_rtfFormInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_setCurrentScrollSelectionForm, [p_scrollSelectionForm])
        JR.call(this, :jm_setSelectedRtsFormInput, [p_rtfFormInput])
    end)
  end


  def jm_setSelectedRTSLayer(this, p_rtSLayer, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_rtSLayer != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && (JR.aget(JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getGroupInterface, []), 0) != JR.aget(JR.call(p_rtSLayer, :jm_getGroupInterface, []), 0))) do
            JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_add, [ErrorSound.jm_getInstance()])
            JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :notYoursGameNotificationEvent)])
            throw({:jreturn, nil})
        end
        l_gameCanvas = JR.call(this, :jm_getGameCanvas, [])
        if (p_rtSLayer != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_add, [SelectBuildingSound.jm_getInstance()])
            l_rtsLayer = p_rtSLayer
            JR.call(l_rtsLayer, :jm_select, [])
            __MODULE__.jm_updateFormForLayer(this, l_rtsLayer)
            if (JR.call(l_gameCanvas, :jm_getGameState, []) == JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)) do
                if JR.call(l_rtsLayer, :jm_isSelfUpgradeable, []) do
                    JR.call(l_gameCanvas, :jm_updateCurrentTouchInputFactory, [RTSTouchButtonsBuilder.jnew()])
                else
                    JR.call(l_gameCanvas, :jm_updateCurrentTouchInputFactory, [NoBuildingSelectedTouchButtonsBuilder.jnew()])
                end
            else
                l_endLevelTouchButtonsBuilder = EndLevelTouchButtonsBuilder.jnew()
                if (JR.get(this, :touchButtonsBuilderFactory) != nil) do
                    JR.call(l_endLevelTouchButtonsBuilder, :jm_add, [JR.call(JR.get(this, :touchButtonsBuilderFactory), :jm_getInstance, [])])
                end
                JR.call(l_gameCanvas, :jm_updateCurrentTouchInputFactory, [l_endLevelTouchButtonsBuilder])
            end
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Set Player Default Form", this, "setSelectedRTSLayer"])
            JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_setCurrentScrollSelectionForm, [JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getBuildingScrollSelectionForm, [])])
            JR.call(this, :jm_setSelectedRtsFormInput, [JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getRTSFormInput, [])])
            JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_setSelectedRTSLayer, [CollidableDestroyableDamageableLayer.jm_getNullInstance()])
            if (JR.call(l_gameCanvas, :jm_getGameState, []) == JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)) do
                JR.call(l_gameCanvas, :jm_updateCurrentTouchInputFactory, [NoBuildingSelectedTouchButtonsBuilder.jnew()])
            else
                l_endLevelNoBuildingSelectedTouchButtonsBuilder = EndLevelNoBuildingSelectedTouchButtonsBuilder.jnew()
                if (JR.get(this, :touchButtonsBuilderFactory) != nil) do
                    JR.call(l_endLevelNoBuildingSelectedTouchButtonsBuilder, :jm_add, [JR.call(JR.get(this, :touchButtonsBuilderFactory), :jm_getInstance, [])])
                end
                JR.call(l_gameCanvas, :jm_updateCurrentTouchInputFactory, [l_endLevelNoBuildingSelectedTouchButtonsBuilder])
            end
        end
        JR.call(JR.call(this, :jm_getSelectedRtsFormInput, []), :jm_setSelectedGeographicCellPosition, [p_geographicMapCellPosition])
        JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_setSelectedRTSLayer, [p_rtSLayer])
        JR.call(this, :jm_updatePaintable, [])
    end)
  end


  def jm_updatePaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_getSelectedBasicArrayList, [])
        if (JR.call(l_list, :jm_size, []) > 1) do
            l_geographicMapCompositeInterface = JR.call(this, :jm_getGameCanvas, [])
            l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
            JR.call(JR.get(this, :multiSelectPaintable), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
            JR.call(JR.get(this, :multiSelectPaintable), :jm_update, [l_list])
            JR.call(JR.call(this, :jm_getRTSLayerInfoPaintable, []), :jm_updateRTSLayerInfoSelection, [JR.get(this, :multiSelectPaintable)])
        else
            if (JR.call(l_list, :jm_size, []) == 1) do
            l_rtsLayer = JR.call(l_list, :jm_get, [0])
            JR.call(JR.call(this, :jm_getRTSLayerInfoPaintable, []), :jm_updateRTSLayerInfoSelection, [JR.call(l_rtsLayer, :jm_createHudPaintable, [])])
        else
            JR.call(JR.call(this, :jm_getRTSLayerInfoPaintable, []), :jm_updateRTSLayerInfoInit, [NullInitUpdatePaintable.jm_getInstance()])
        end
        end
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(RTSPlayerGameInput, :jm_paint, [this, p_graphics])
        if ((JR.get(this, :startPoint) != JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO)) && (JR.get(this, :endPoint) != JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))) do
            JR.call(p_graphics, :jm_setColor, [JR.call(JR.get(BasicColorFactory.jm_getInstance(), :RED), :jm_intValue, [])])
            JR.lset(f, :rectX1, JR.call(JR.get(this, :startPoint), :jm_getX, []))
            JR.lset(f, :rectY1, JR.call(JR.get(this, :startPoint), :jm_getY, []))
            JR.lset(f, :rectX2, JR.call(JR.get(this, :endPoint), :jm_getX, []))
            JR.lset(f, :rectY2, JR.call(JR.get(this, :endPoint), :jm_getY, []))
            if (JR.lget(f, :rectX1) > JR.lget(f, :rectX2)) do
                JR.lset(f, :rectX2, JR.lget(f, :rectX1))
                JR.lset(f, :rectX1, JR.call(JR.get(this, :endPoint), :jm_getX, []))
            end
            if (JR.lget(f, :rectY1) > JR.lget(f, :rectY2)) do
                JR.lset(f, :rectY2, JR.lget(f, :rectY1))
                JR.lset(f, :rectY1, JR.call(JR.get(this, :endPoint), :jm_getY, []))
            end
            JR.call(p_graphics, :jm_drawRect, [JR.lget(f, :rectX1), JR.lget(f, :rectY1), JR.int32(JR.lget(f, :rectX2) - JR.lget(f, :rectX1)), JR.int32(JR.lget(f, :rectY2) - JR.lget(f, :rectY1))])
        end
    end)
  end


  def jm_onMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_add, [p_motionGestureEvent])
    end)
  end


  def jm_onScrolledMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getSelectedRtsLayer(this) do
    _ = this
    JR.get(this, :selectedRtsLayer)
  end


  def jm_setSelectedRtsLayer(this, p_selectedRtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :selectedRtsLayer, p_selectedRtsLayer)
    end)
  end
end


