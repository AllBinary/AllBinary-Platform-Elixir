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

defmodule RTSPlayerGameInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PlayerGameInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_onDisplayChangeEvent), do: DisplayChangeEvent
  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(:jm_processMotionInput), do: AllBinaryLayerManager
  def jparam_type(:jm_select), do: MotionGestureEvent
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setSelectedRtsFormInput), do: RTSFormInput
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :inputProcessorArray, nil)
    JR.put(this, :removeInputProcessorArray, nil)
    JR.put(this, :inputList, nil)
    JR.put(this, :isSingleKeyProcessing, false)
    JR.put(this, :gameCanvas, nil)
    JR.put(this, :motionGestureInputList, nil)
    JR.put(this, :scrollPlayerGameInput, nil)
    JR.put(this, :selectedRTSLayerPlayerGameInput, nil)
    JR.put(this, :towerInfoPaintable, nil)
    JR.put(this, :rtsPlayerLayerInterface, nil)
    JR.put(this, :layerPositionFinderInterface, nil)
    JR.put(this, :selectedRtsFormInput, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :inputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        JR.rput(this, :removeInputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        
        JR.put(this, :isSingleKeyProcessing, (JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_REPEAT_PRESS)]) || JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_PRESS)])))
        
        JR.rput(this, :motionGestureInputList, BasicArrayListD.jnew())
        
        
        
        
        
        JR.rput(this, :selectedRtsFormInput, NullRTSFormInputFactory.jm_getInstance())
    nil
  end


  def jnew(p_gameCanvas, p_inputList, p_playerInputId, p_towerInfoPaintable, p_rtsPlayerLayerInterface, p_layerPositionFinderInterface, p_selectRTSLayerVisitorFactoryInterface) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameCanvas, p_inputList, p_playerInputId, p_towerInfoPaintable, p_rtsPlayerLayerInterface, p_layerPositionFinderInterface, p_selectRTSLayerVisitorFactoryInterface)
    this
  end

  def jinit(this, p_gameCanvas, p_inputList, p_playerInputId, p_towerInfoPaintable, p_rtsPlayerLayerInterface, p_layerPositionFinderInterface, p_selectRTSLayerVisitorFactoryInterface) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        PlayerGameInput.jinit(this, p_inputList, BasicArrayListD.jnew(), p_playerInputId)
        RTSPlayerGameInput.jinitfields(this)
        JR.call(this, :jm_initInputProcessors, [])
        JR.rput(this, :gameCanvas, p_gameCanvas)
        JR.rput(this, :inputList, p_inputList)
        JR.rput(this, :towerInfoPaintable, p_towerInfoPaintable)
        JR.rput(this, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
        JR.rput(this, :selectedRTSLayerPlayerGameInput, SelectedRTSLayersPlayerGameInput.jnew(JR.call(this, :jm_getRTSLayerInfoPaintable, []), JR.call(this, :jm_getRtsPlayerLayerInterface, []), JR.get(this, :inputList), p_playerInputId, p_selectRTSLayerVisitorFactoryInterface))
        if (JR.get(this, :rtsPlayerLayerInterface) != NullRTSLayer.jstatic_NULL_RTS_LAYER()) do
            JR.call(this, :jm_setSelectedRtsFormInput, [JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getRTSFormInput, [])])
        end
        l_geographicMapCompositeInterface = JR.call(JR.get(this, :gameCanvas), :jm_getLayerManager, [])
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        JR.rput(this, :scrollPlayerGameInput, ScrollMapPlayerGameInput.jnew(l_geographicMapInterface, JR.get(this, :inputList), p_playerInputId))
        JR.rput(this, :layerPositionFinderInterface, p_layerPositionFinderInterface)
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :selectedRTSLayerPlayerGameInput), :jm_setAllBinaryGameLayerManager, [p_allBinaryGameLayerManager])
        if (JR.get(this, :selectedRtsFormInput) != NullRTSFormInputFactory.jm_getInstance()) do
            JR.call(JR.get(this, :selectedRtsFormInput), :jm_setAllBinaryGameLayerManager, [p_allBinaryGameLayerManager])
        end
    end)
  end


  def jm_onDisplayChangeEvent(this, p_displayChangeEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "onDisplayChangeEvent"])
            JR.call(JR.call(this, :jm_getRTSLayerInfoPaintable, []), :jm_update, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onDisplayChangeEvent", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_left(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getCurrentScrollSelectionForm, []), :jm_processInputKey, [MidpCanvas.jstatic_LEFT()])
    end)
  end


  def jm_right(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getCurrentScrollSelectionForm, []), :jm_processInputKey, [MidpCanvas.jstatic_RIGHT()])
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_LEFT(), RTSPlayerLeftGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_NUM0(), JR.aget(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_LEFT()))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_RIGHT(), RTSPlayerRightGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_POUND(), JR.aget(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_RIGHT()))
        JR.aset(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_NUM1(), RTSPlayerFireGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_NUM3(), JR.aget(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_NUM1()))
        JR.aset(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_NUM3(), JR.aget(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_NUM1()))
        JR.aset(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_LEFT(), JR.aget(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_NUM1()))
        JR.aset(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_RIGHT(), JR.aget(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_NUM1()))
        JR.aset(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_NUM0(), JR.aget(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_NUM1()))
        JR.aset(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_POUND(), JR.aget(JR.get(this, :removeInputProcessorArray), MidpCanvas.jstatic_KEY_NUM1()))
        GameInputProcessorUtil.jm_init(JR.get(this, :inputProcessorArray))
        GameInputProcessorUtil.jm_init(JR.get(this, :removeInputProcessorArray))
    end)
  end


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_processMotionInput, [p_layerManager])
            l_size = JR.call(JR.get(this, :inputList), :jm_size, [])
            JR.lset(f, :key, 0)
            (jloop_n98456 = fn jloop_n98456, l_index ->
              if (l_index < l_size) do
                l_gameKeyEvent = JR.call(JR.get(this, :inputList), :jm_get, [l_index])
                JR.lset(f, :key, JR.call(l_gameKeyEvent, :jm_getKey, []))
                JR.call(JR.call(this, :jm_getScrollPlayerGameInput, []), :jm_processInputKey, [JR.lget(f, :key)])
                JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_processInputKey, [JR.lget(f, :key)])
                JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.lget(f, :key)), :jm_processEvent, [p_layerManager, l_gameKeyEvent])
                JR.call(JR.aget(JR.get(this, :removeInputProcessorArray), JR.lget(f, :key)), :jm_processEvent, [p_layerManager, l_gameKeyEvent])
                jloop_n98456.(jloop_n98456, JR.int32(l_index + 1))
              end
            end
            jloop_n98456.(jloop_n98456, 0))
            if JR.call(this, :jm_isIsSingleKeyProcessing, []) do
                JR.call(this, :jm_clear, [])
            else
                JR.call(this, :jm_update, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :PROCESS_INPUT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_processMotionInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_select(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_point = JR.call(p_motionGestureEvent, :jm_getCurrentPoint, [])
        l_geographicMapCompositeInterface = JR.call(JR.get(this, :gameCanvas), :jm_getLayerManager, [])
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        l_allBinaryTiledLayer = JR.call(l_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        l_x = JR.int32(JR.call(l_point, :jm_getX, []) + JR.call(l_allBinaryTiledLayer, :jm_getXP, []))
        l_y = JR.int32(JR.call(l_point, :jm_getY, []) + JR.call(l_allBinaryTiledLayer, :jm_getYP, []))
        JR.lset(f, :geographicMapCellPosition, JR.call(l_geographicMapInterface, :jm_getCellPositionAtXYNoThrow, [l_x, l_y]))
        if (JR.lget(f, :geographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_add, [SelectSound.jm_getInstance()])
            JR.lset(f, :layer, JR.call(JR.get(this, :layerPositionFinderInterface), :jm_getLayerInterface, [JR.lget(f, :geographicMapCellPosition)]))
            if (JR.lget(f, :layer) == AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()) do
                JR.lset(f, :layer, CollidableDestroyableDamageableLayer.jm_getNullInstance())
            else
                JR.lset(f, :geographicMapCellPosition, JR.call(l_geographicMapInterface, :jm_getCellPositionAtXY, [JR.call(JR.lget(f, :layer), :jm_getXP, []), JR.call(JR.lget(f, :layer), :jm_getYP, [])]))
            end
            l_foundRTSLayer = JR.lget(f, :layer)
            JR.call(this, :jm_setSelectedRTSLayer, [l_foundRTSLayer, JR.lget(f, :geographicMapCellPosition)])
        else
            l_commonLabels = CommonLabels.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Off Of Map -"]), :jm_append, [JR.get(l_commonLabels, :WIDTH_LABEL)]), :jm_appendint, [JR.call(l_allBinaryTiledLayer, :jm_getWidth, [])]), :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)]), :jm_appendint, [JR.call(l_allBinaryTiledLayer, :jm_getHeight, [])]), :jm_toString, []), this, "select"])
        end
    end)
  end


  def jm_setSelectedRTSLayer(this, p_rtsLayer, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_setSelectedRTSLayer, [p_rtsLayer])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_geographicMapCellPosition = JR.call(JR.call(this, :jm_getSelectedRtsFormInput, []), :jm_getSelectedGeographicCellPosition, [])
        l_geographicMapCompositeInterface = JR.call(JR.get(this, :gameCanvas), :jm_getLayerManager, [])
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        l_allBinaryTiledLayer = JR.call(l_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        JR.call(p_graphics, :jm_setColor, [JR.call(JR.get(BasicColorFactory.jm_getInstance(), :GREEN), :jm_intValue, [])])
        l_list = JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_getPaintSelectedRTSLayersList, [])
        JR.lset(f, :width, 0)
        JR.lset(f, :height, 0)
        if (JR.call(l_list, :jm_size, []) > 0) do
            (jloop_n100985 = fn jloop_n100985, l_index ->
              if (l_index >= 0) do
                l_rtsLayer = JR.call(l_list, :jm_get, [l_index])
                JR.lset(f, :width, JR.call(l_rtsLayer, :jm_getWidth, []))
                JR.lset(f, :height, JR.call(l_rtsLayer, :jm_getHeight, []))
                JR.call(p_graphics, :jm_drawRect, [JR.int32(JR.call(l_rtsLayer, :jm_getXP, []) - JR.call(l_allBinaryTiledLayer, :jm_getXP, [])), JR.int32(JR.call(l_rtsLayer, :jm_getYP, []) - JR.call(l_allBinaryTiledLayer, :jm_getYP, [])), JR.lget(f, :width), JR.lget(f, :height)])
                jloop_n100985.(jloop_n100985, JR.int32(l_index - 1))
              end
            end
            jloop_n100985.(jloop_n100985, JR.int32(JR.call(l_list, :jm_size, []) - 1)))
        else
            if (l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            l_point = JR.call(l_geographicMapCellPosition, :jm_getPoint, [])
            JR.lset(f, :width, JR.call(l_allBinaryTiledLayer, :jm_getCellWidth, []))
            JR.lset(f, :height, JR.call(l_allBinaryTiledLayer, :jm_getCellHeight, []))
            JR.call(p_graphics, :jm_drawRect, [JR.int32(JR.call(l_point, :jm_getX, []) - JR.call(l_allBinaryTiledLayer, :jm_getXP, [])), JR.int32(JR.call(l_point, :jm_getY, []) - JR.call(l_allBinaryTiledLayer, :jm_getYP, [])), JR.lget(f, :width), JR.lget(f, :height)])
        end
        end
    end)
  end


  def jm_updatePaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getSelectedBuildingPlayerGameInput(this) do
    _ = this
    JR.get(this, :selectedRTSLayerPlayerGameInput)
  end


  def jm_getSelectedRtsFormInput(this) do
    _ = this
    JR.get(this, :selectedRtsFormInput)
  end


  def jm_setSelectedRtsFormInput(this, p_selectedRtsFormInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["RTSFormInput: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_selectedRtsFormInput])]), :jm_toString, []), this, "setSelectedRtsFormInput"])
        JR.rput(this, :selectedRtsFormInput, p_selectedRtsFormInput)
    end)
  end


  def jm_getRtsPlayerLayerInterface(this) do
    _ = this
    JR.get(this, :rtsPlayerLayerInterface)
  end


  def jm_getRTSLayerInfoPaintable(this) do
    _ = this
    JR.get(this, :towerInfoPaintable)
  end


  def jm_getMotionGestureInputList(this) do
    _ = this
    JR.get(this, :motionGestureInputList)
  end


  def jm_getGameCanvas(this) do
    _ = this
    JR.get(this, :gameCanvas)
  end


  def jm_isIsSingleKeyProcessing(this) do
    _ = this
    JR.get(this, :isSingleKeyProcessing)
  end


  def jm_getScrollPlayerGameInput(this) do
    _ = this
    JR.get(this, :scrollPlayerGameInput)
  end
end


