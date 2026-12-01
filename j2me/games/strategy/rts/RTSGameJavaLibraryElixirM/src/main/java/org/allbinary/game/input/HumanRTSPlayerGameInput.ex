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
        JR.put(this, :gameStateFactory, GameStateFactory.jm_getInstance())
        JR.put(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.put(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.put(this, :PRESSED, JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED))
        JR.put(this, :RELEASED, JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED))
        
        
        JR.put(this, :selectedRtsLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        JR.put(this, :startPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
        JR.put(this, :endPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
        JR.put(this, :POSSIBLE, "Possible: ")
        JR.put(this, :AT, "At: ")
        JR.put(this, :METHOD, "makeSelection")
        JR.put(this, :ADDING, "Adding: ")
        JR.put(this, :SPACE, JR.get(CommonSeps.jm_getInstance(), :SPACE))
        JR.put(this, :multiSelectPaintable, MultiSelectPaintable.jnew())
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
      JR.lset(f, :gameCanvas, p_gameCanvas)
      JR.lset(f, :inputList, p_inputList)
      JR.lset(f, :playerInputId, p_playerInputId)
      JR.lset(f, :towerInfoPaintable, p_towerInfoPaintable)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerPositionFinderInterface, p_layerPositionFinderInterface)
      JR.lset(f, :selectRTSLayerVisitorFactoryInterface, p_selectRTSLayerVisitorFactoryInterface)
      JR.lset(f, :touchButtonsBuilderFactory, p_touchButtonsBuilderFactory)
        RTSPlayerGameInput.jinit(this, JR.lget(f, :gameCanvas), JR.lget(f, :inputList), JR.lget(f, :playerInputId), JR.lget(f, :towerInfoPaintable), JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerPositionFinderInterface), JR.lget(f, :selectRTSLayerVisitorFactoryInterface))
        HumanRTSPlayerGameInput.jinitfields(this)
        JR.put(this, :touchButtonsBuilderFactory, JR.lget(f, :touchButtonsBuilderFactory))
        JR.lset(f, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.put(this, :notYoursGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NOT_YOURS), JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_addListenerInterface, [this])
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        JR.lset(f, :geographicMapCompositeInterface, JR.lget(f, :allBinaryGameLayerManager))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.call(JR.get(this, :notYoursGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_processDraggingMotionInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        JR.lset(f, :motionGestureEvent, JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_get, [JR.int32(JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_size, []) - 1)]))
        JR.lset(f, :motionGestureInput, JR.call(JR.lget(f, :motionGestureEvent), :jm_getMotionGesture, []))
        JR.lset(f, :rtsFormInput, JR.call(this, :jm_getSelectedRtsFormInput, []))
        if (JR.lget(f, :motionGestureInput) == JR.get(this, :PRESSED)) do
            JR.lset(f, :point, JR.call(JR.lget(f, :motionGestureEvent), :jm_getCurrentPoint, []))
            if JR.call(JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getCurrentScrollSelectionForm, []), :jm_isInForm, [JR.lget(f, :point)]) do
                JR.put(this, :isDragging, JR.call(JR.lget(f, :rtsFormInput), :jm_processSticky, [JR.call(this, :jm_getSelectedRtsLayer, []), JR.call(this, :jm_getRtsPlayerLayerInterface, []), JR.lget(f, :layerManager), JR.lget(f, :point)]))
            end
        else
            if (JR.lget(f, :motionGestureInput) == JR.get(this, :RELEASED)) do
            JR.lset(f, :point, JR.call(JR.lget(f, :motionGestureEvent), :jm_getCurrentPoint, []))
            if JR.call(JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getCurrentScrollSelectionForm, []), :jm_isInForm, [JR.lget(f, :point)]) do
                JR.call(JR.lget(f, :rtsFormInput), :jm_processAtPoint, [JR.call(this, :jm_getSelectedRtsLayer, []), JR.call(this, :jm_getRtsPlayerLayerInterface, []), JR.lget(f, :layerManager), JR.lget(f, :point)])
            else
                if JR.call(JR.lget(f, :rtsFormInput), :jm_isStickyItemSelected, []) do
                JR.lset(f, :previousRtsFormInput, JR.lget(f, :rtsFormInput))
                JR.call(this, :jm_select, [JR.lget(f, :motionGestureEvent)])
                JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_selectAllPreselected, [])
                JR.call(JR.lget(f, :previousRtsFormInput), :jm_processAtPoint, [JR.call(this, :jm_getSelectedRtsLayer, []), JR.call(this, :jm_getRtsPlayerLayerInterface, []), JR.lget(f, :layerManager), JR.lget(f, :point)])
                JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_deselectAllPreselected, [])
            else
                JR.call(this, :jm_select, [JR.lget(f, :motionGestureEvent)])
            end
            end
            JR.call(JR.lget(f, :rtsFormInput), :jm_setStickyItemSelected, [false])
            JR.call(JR.lget(f, :rtsFormInput), :jm_setSelectedStickyItem, [ABCustomItem.jm_getNullInstance()])
            JR.call(JR.lget(f, :rtsFormInput), :jm_setSelectedStickyItemIndex, [-1])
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
        JR.lset(f, :rtsLayerList, JR.get(JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getPlayerOwnedRTSLayers, []), :rtsLayerList))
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
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :AT)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :rectX1)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :rectY1)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :rectX2)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :rectY2)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(this, :METHOD)])
        JR.lset(f, :rtsLayer, nil)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :rtsLayerList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :rtsLayer, JR.call(JR.lget(f, :rtsLayerList), :jm_get, [JR.lget(f, :index)]))
            JR.call(JR.lget(f, :stringBuffer), :jm_delete, [0, JR.call(JR.lget(f, :stringBuffer), :jm_length, [])])
            JR.lset(f, :viewPosition, JR.call(JR.lget(f, :rtsLayer), :jm_getViewPosition, []))
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :POSSIBLE)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :rtsLayer), :jm_getName, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :SPACE)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :AT)])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32((JR.add(JR.call(JR.lget(f, :viewPosition), :jm_getX, []), JR.call(JR.lget(f, :rtsLayer), :jm_getHalfWidth, []))))])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :SPACE)])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32((JR.add(JR.call(JR.lget(f, :viewPosition), :jm_getY, []), JR.call(JR.lget(f, :rtsLayer), :jm_getHalfHeight, []))))])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(this, :METHOD)])
            if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.lget(f, :rectX1), JR.lget(f, :rectY1), JR.lget(f, :rectX2), JR.lget(f, :rectY2), JR.add(JR.call(JR.lget(f, :viewPosition), :jm_getX, []), JR.call(JR.lget(f, :rtsLayer), :jm_getHalfWidth, [])), JR.add(JR.call(JR.lget(f, :viewPosition), :jm_getY, []), JR.call(JR.lget(f, :rtsLayer), :jm_getHalfHeight, []))]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :ADDING)]), :jm_append, [JR.call(JR.lget(f, :rtsLayer), :jm_getName, [])]), :jm_toString, []), this, JR.get(this, :METHOD)])
                JR.call(JR.lget(f, :rtsLayer), :jm_select, [])
                JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_addSelectedRTSLayer, [JR.lget(f, :rtsLayer)])
            end
        end)
        JR.lset(f, :gameLayer, JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_getLastSelectedRtsLayer, []))
        if (JR.lget(f, :gameLayer) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.lset(f, :lastRTSLayer, JR.lget(f, :gameLayer))
            if (JR.call(JR.lget(f, :lastRTSLayer), :jm_getScrollSelectionForm, []) != ScrollSelectionForm.jm_getNullScrollSelectionForm()) do
                JR.call(this, :jm_updateForm, [JR.call(JR.lget(f, :lastRTSLayer), :jm_getScrollSelectionForm, []), JR.call(JR.lget(f, :lastRTSLayer), :jm_getRTSFormInput, [])])
                JR.call(this, :jm_setSelectedRtsLayer, [JR.lget(f, :lastRTSLayer)])
            end
        end
        JR.call(this, :jm_updatePaintable, [])
    end)
  end


  def jm_processSelectionBoxMotionInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        JR.lset(f, :index, JR.int32(JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :motionGestureEvent, JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :motionGestureInput, JR.call(JR.lget(f, :motionGestureEvent), :jm_getMotionGesture, []))
            JR.lset(f, :point, JR.call(JR.lget(f, :motionGestureEvent), :jm_getCurrentPoint, []))
            if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
                JR.put(this, :startPoint, JR.lget(f, :point))
                JR.put(this, :endPoint, JR.lget(f, :point))
            else
                if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                JR.put(this, :endPoint, JR.lget(f, :point))
                JR.call(this, :jm_makeSelection, [])
                JR.put(this, :startPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
                JR.put(this, :endPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
            else
                JR.put(this, :endPoint, JR.lget(f, :point))
            end
            end
        end)
    end)
  end


  def jm_processMotionInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        if (JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_size, []) > 0) do
            JR.lset(f, :endDrag, JR.call(this, :jm_processDraggingMotionInput, [JR.lget(f, :layerManager)]))
            if !JR.get(this, :isDragging) do
                JR.call(this, :jm_processSelectionBoxMotionInput, [JR.lget(f, :layerManager)])
            end
            if JR.lget(f, :endDrag) do
                JR.put(this, :isDragging, false)
            end
        end
        JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_clear, [])
    end)
  end


  def jm_setSelectedRtsFormInput(this, p_selectedRtsFormInput) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedRtsFormInput, p_selectedRtsFormInput)
        JR.lset(f, :logUtil, LogUtil.jm_getInstance())
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :selectedRtsFormInput)])]), :jm_toString, []), this, "setSelectedRtsFormInput"])
        JR.scall(RTSPlayerGameInput, :jm_setSelectedRtsFormInput, [this, JR.lget(f, :selectedRtsFormInput)])
        JR.call(this, :jm_setSelectedRtsLayer, [CollidableDestroyableDamageableLayer.jm_getNullInstance()])
    end)
  end


  def jm_updateFormForLayer(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.lset(f, :scrollSelectionForm, JR.call(JR.lget(f, :rtsLayer), :jm_getScrollSelectionForm, []))
        if ((JR.lget(f, :scrollSelectionForm) != ScrollSelectionForm.jm_getNullScrollSelectionForm()) && (JR.aget(JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getGroupInterface, []), 0) == JR.aget(JR.call(JR.lget(f, :rtsLayer), :jm_getGroupInterface, []), 0))) do
            JR.call(this, :jm_updateForm, [JR.lget(f, :scrollSelectionForm), JR.call(JR.lget(f, :rtsLayer), :jm_getRTSFormInput, [])])
            JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_setSelectedRTSLayer, [CollidableDestroyableDamageableLayer.jm_getNullInstance()])
            JR.call(this, :jm_setSelectedRtsLayer, [JR.lget(f, :rtsLayer)])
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
      f = JR.frame()
      _ = f
      JR.lset(f, :scrollSelectionForm, p_scrollSelectionForm)
      JR.lset(f, :rtfFormInput, p_rtfFormInput)
        JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_setCurrentScrollSelectionForm, [JR.lget(f, :scrollSelectionForm)])
        JR.call(this, :jm_setSelectedRtsFormInput, [JR.lget(f, :rtfFormInput)])
    end)
  end


  def jm_setSelectedRTSLayer(this, p_rtSLayer, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtSLayer, p_rtSLayer)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        if ((JR.lget(f, :rtSLayer) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && (JR.aget(JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getGroupInterface, []), 0) != JR.aget(JR.call(JR.lget(f, :rtSLayer), :jm_getGroupInterface, []), 0))) do
            JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_add, [ErrorSound.jm_getInstance()])
            JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :notYoursGameNotificationEvent)])
            throw({:jreturn, nil})
        end
        JR.lset(f, :gameCanvas, JR.call(this, :jm_getGameCanvas, []))
        if (JR.lget(f, :rtSLayer) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_add, [SelectBuildingSound.jm_getInstance()])
            JR.lset(f, :rtsLayer, JR.lget(f, :rtSLayer))
            JR.call(JR.lget(f, :rtsLayer), :jm_select, [])
            JR.call(this, :jm_updateFormForLayer, [JR.lget(f, :rtsLayer)])
            if (JR.call(JR.lget(f, :gameCanvas), :jm_getGameState, []) == JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)) do
                if JR.call(JR.lget(f, :rtsLayer), :jm_isSelfUpgradeable, []) do
                    JR.call(JR.lget(f, :gameCanvas), :jm_updateCurrentTouchInputFactory, [RTSTouchButtonsBuilder.jnew()])
                else
                    JR.call(JR.lget(f, :gameCanvas), :jm_updateCurrentTouchInputFactory, [NoBuildingSelectedTouchButtonsBuilder.jnew()])
                end
            else
                JR.lset(f, :endLevelTouchButtonsBuilder, EndLevelTouchButtonsBuilder.jnew())
                if (JR.get(this, :touchButtonsBuilderFactory) != nil) do
                    JR.call(JR.lget(f, :endLevelTouchButtonsBuilder), :jm_add, [JR.call(JR.get(this, :touchButtonsBuilderFactory), :jm_getInstance, [])])
                end
                JR.call(JR.lget(f, :gameCanvas), :jm_updateCurrentTouchInputFactory, [JR.lget(f, :endLevelTouchButtonsBuilder)])
            end
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Set Player Default Form", this, "setSelectedRTSLayer"])
            JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_setCurrentScrollSelectionForm, [JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getBuildingScrollSelectionForm, [])])
            JR.call(this, :jm_setSelectedRtsFormInput, [JR.call(JR.call(this, :jm_getRtsPlayerLayerInterface, []), :jm_getRTSFormInput, [])])
            JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_setSelectedRTSLayer, [CollidableDestroyableDamageableLayer.jm_getNullInstance()])
            if (JR.call(JR.lget(f, :gameCanvas), :jm_getGameState, []) == JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)) do
                JR.call(JR.lget(f, :gameCanvas), :jm_updateCurrentTouchInputFactory, [NoBuildingSelectedTouchButtonsBuilder.jnew()])
            else
                JR.lset(f, :endLevelNoBuildingSelectedTouchButtonsBuilder, EndLevelNoBuildingSelectedTouchButtonsBuilder.jnew())
                if (JR.get(this, :touchButtonsBuilderFactory) != nil) do
                    JR.call(JR.lget(f, :endLevelNoBuildingSelectedTouchButtonsBuilder), :jm_add, [JR.call(JR.get(this, :touchButtonsBuilderFactory), :jm_getInstance, [])])
                end
                JR.call(JR.lget(f, :gameCanvas), :jm_updateCurrentTouchInputFactory, [JR.lget(f, :endLevelNoBuildingSelectedTouchButtonsBuilder)])
            end
        end
        JR.call(JR.call(this, :jm_getSelectedRtsFormInput, []), :jm_setSelectedGeographicCellPosition, [JR.lget(f, :geographicMapCellPosition)])
        JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_setSelectedRTSLayer, [JR.lget(f, :rtSLayer)])
        JR.call(this, :jm_updatePaintable, [])
    end)
  end


  def jm_updatePaintable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :list, JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_getSelectedBasicArrayList, []))
        if (JR.call(JR.lget(f, :list), :jm_size, []) > 1) do
            JR.lset(f, :geographicMapCompositeInterface, JR.call(this, :jm_getGameCanvas, []))
            JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
            JR.call(JR.get(this, :multiSelectPaintable), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
            JR.call(JR.get(this, :multiSelectPaintable), :jm_update, [JR.lget(f, :list)])
            JR.call(JR.call(this, :jm_getRTSLayerInfoPaintable, []), :jm_updateRTSLayerInfoSelection, [JR.get(this, :multiSelectPaintable)])
        else
            if (JR.call(JR.lget(f, :list), :jm_size, []) == 1) do
            JR.lset(f, :rtsLayer, JR.call(JR.lget(f, :list), :jm_get, [0]))
            JR.call(JR.call(this, :jm_getRTSLayerInfoPaintable, []), :jm_updateRTSLayerInfoSelection, [JR.call(JR.lget(f, :rtsLayer), :jm_createHudPaintable, [])])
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
      JR.lset(f, :graphics, p_graphics)
        JR.scall(RTSPlayerGameInput, :jm_paint, [this, JR.lget(f, :graphics)])
        if ((JR.get(this, :startPoint) != JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO)) && (JR.get(this, :endPoint) != JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))) do
            JR.call(JR.lget(f, :graphics), :jm_setColor, [JR.call(JR.get(BasicColorFactory.jm_getInstance(), :RED), :jm_intValue, [])])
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
            JR.call(JR.lget(f, :graphics), :jm_drawRect, [JR.lget(f, :rectX1), JR.lget(f, :rectY1), JR.int32(JR.lget(f, :rectX2) - JR.lget(f, :rectX1)), JR.int32(JR.lget(f, :rectY2) - JR.lget(f, :rectY1))])
        end
    end)
  end


  def jm_onMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :motionGestureEvent, p_motionGestureEvent)
        JR.call(JR.call(this, :jm_getMotionGestureInputList, []), :jm_add, [JR.lget(f, :motionGestureEvent)])
    end)
  end


  def jm_onScrolledMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :motionGestureEvent, p_motionGestureEvent)
        nil
    end)
  end


  def jm_getSelectedRtsLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :selectedRtsLayer)})
    end)
  end


  def jm_setSelectedRtsLayer(this, p_selectedRtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedRtsLayer, p_selectedRtsLayer)
        JR.put(this, :selectedRtsLayer, JR.lget(f, :selectedRtsLayer))
    end)
  end
end


