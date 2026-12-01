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
        JR.put(this, :inputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        JR.put(this, :removeInputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        
        JR.put(this, :isSingleKeyProcessing, (JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_REPEAT_PRESS)]) || JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_PRESS)])))
        
        JR.put(this, :motionGestureInputList, BasicArrayListD.jnew())
        
        
        
        
        
        JR.put(this, :selectedRtsFormInput, NullRTSFormInputFactory.jm_getInstance())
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
      JR.lset(f, :gameCanvas, p_gameCanvas)
      JR.lset(f, :inputList, p_inputList)
      JR.lset(f, :playerInputId, p_playerInputId)
      JR.lset(f, :towerInfoPaintable, p_towerInfoPaintable)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerPositionFinderInterface, p_layerPositionFinderInterface)
      JR.lset(f, :selectRTSLayerVisitorFactoryInterface, p_selectRTSLayerVisitorFactoryInterface)
        PlayerGameInput.jinit(this, JR.lget(f, :inputList), BasicArrayListD.jnew(), JR.lget(f, :playerInputId))
        RTSPlayerGameInput.jinitfields(this)
        JR.call(this, :jm_initInputProcessors, [])
        JR.put(this, :gameCanvas, JR.lget(f, :gameCanvas))
        JR.put(this, :inputList, JR.lget(f, :inputList))
        JR.put(this, :towerInfoPaintable, JR.lget(f, :towerInfoPaintable))
        JR.put(this, :rtsPlayerLayerInterface, JR.lget(f, :rtsPlayerLayerInterface))
        JR.put(this, :selectedRTSLayerPlayerGameInput, SelectedRTSLayersPlayerGameInput.jnew(JR.call(this, :jm_getRTSLayerInfoPaintable, []), JR.call(this, :jm_getRtsPlayerLayerInterface, []), JR.get(this, :inputList), JR.lget(f, :playerInputId), JR.lget(f, :selectRTSLayerVisitorFactoryInterface)))
        if (JR.get(this, :rtsPlayerLayerInterface) != NullRTSLayer.jstatic_NULL_RTS_LAYER()) do
            JR.call(this, :jm_setSelectedRtsFormInput, [JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getRTSFormInput, [])])
        end
        JR.lset(f, :geographicMapCompositeInterface, JR.call(JR.get(this, :gameCanvas), :jm_getLayerManager, []))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.put(this, :scrollPlayerGameInput, ScrollMapPlayerGameInput.jnew(JR.lget(f, :geographicMapInterface), JR.get(this, :inputList), JR.lget(f, :playerInputId)))
        JR.put(this, :layerPositionFinderInterface, JR.lget(f, :layerPositionFinderInterface))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        JR.call(JR.get(this, :selectedRTSLayerPlayerGameInput), :jm_setAllBinaryGameLayerManager, [JR.lget(f, :allBinaryGameLayerManager)])
        if (JR.get(this, :selectedRtsFormInput) != NullRTSFormInputFactory.jm_getInstance()) do
            JR.call(JR.get(this, :selectedRtsFormInput), :jm_setAllBinaryGameLayerManager, [JR.lget(f, :allBinaryGameLayerManager)])
        end
    end)
  end


  def jm_onDisplayChangeEvent(this, p_displayChangeEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :displayChangeEvent, p_displayChangeEvent)
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "onDisplayChangeEvent"])
            JR.call(JR.call(this, :jm_getRTSLayerInfoPaintable, []), :jm_update, [])
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onDisplayChangeEvent", JR.lget(f, :e)])
        end
    end)
  end


  def jm_left(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getCurrentScrollSelectionForm, []), :jm_processInputKey, [Canvas.jstatic_LEFT()])
    end)
  end


  def jm_right(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getCurrentScrollSelectionForm, []), :jm_processInputKey, [Canvas.jstatic_RIGHT()])
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_LEFT(), RTSPlayerLeftGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_KEY_NUM0(), JR.aget(JR.get(this, :inputProcessorArray), Canvas.jstatic_LEFT()))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_RIGHT(), RTSPlayerRightGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_KEY_POUND(), JR.aget(JR.get(this, :inputProcessorArray), Canvas.jstatic_RIGHT()))
        JR.aset(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_NUM1(), RTSPlayerFireGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_NUM3(), JR.aget(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_NUM1()))
        JR.aset(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_NUM3(), JR.aget(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_NUM1()))
        JR.aset(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_LEFT(), JR.aget(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_NUM1()))
        JR.aset(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_RIGHT(), JR.aget(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_NUM1()))
        JR.aset(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_NUM0(), JR.aget(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_NUM1()))
        JR.aset(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_POUND(), JR.aget(JR.get(this, :removeInputProcessorArray), Canvas.jstatic_KEY_NUM1()))
        GameInputProcessorUtil.jm_init(JR.get(this, :inputProcessorArray))
        GameInputProcessorUtil.jm_init(JR.get(this, :removeInputProcessorArray))
    end)
  end


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        try do
            JR.call(this, :jm_processMotionInput, [JR.lget(f, :layerManager)])
            JR.lset(f, :size, JR.call(JR.get(this, :inputList), :jm_size, []))
            JR.lset(f, :key, 0)
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :gameKeyEvent, JR.call(JR.get(this, :inputList), :jm_get, [JR.lget(f, :index)]))
                JR.lset(f, :key, JR.call(JR.lget(f, :gameKeyEvent), :jm_getKey, []))
                JR.call(JR.call(this, :jm_getScrollPlayerGameInput, []), :jm_processInputKey, [JR.lget(f, :key)])
                JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_processInputKey, [JR.lget(f, :key)])
                JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.lget(f, :key)), :jm_processEvent, [JR.lget(f, :layerManager), JR.lget(f, :gameKeyEvent)])
                JR.call(JR.aget(JR.get(this, :removeInputProcessorArray), JR.lget(f, :key)), :jm_processEvent, [JR.lget(f, :layerManager), JR.lget(f, :gameKeyEvent)])
            end)
            if JR.call(this, :jm_isIsSingleKeyProcessing, []) do
                JR.call(this, :jm_clear, [])
            else
                JR.call(this, :jm_update, [])
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :PROCESS_INPUT), JR.lget(f, :e)])
        end
    end)
  end


  def jm_processMotionInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        nil
    end)
  end


  def jm_select(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :motionGestureEvent, p_motionGestureEvent)
        JR.lset(f, :point, JR.call(JR.lget(f, :motionGestureEvent), :jm_getCurrentPoint, []))
        JR.lset(f, :geographicMapCompositeInterface, JR.call(JR.get(this, :gameCanvas), :jm_getLayerManager, []))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.lset(f, :allBinaryTiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :x, JR.add(JR.call(JR.lget(f, :point), :jm_getX, []), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getXP, [])))
        JR.lset(f, :y, JR.add(JR.call(JR.lget(f, :point), :jm_getY, []), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getYP, [])))
        JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXYNoThrow, [JR.lget(f, :x), JR.lget(f, :y)]))
        if (JR.lget(f, :geographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_add, [SelectSound.jm_getInstance()])
            JR.lset(f, :layer, JR.call(JR.get(this, :layerPositionFinderInterface), :jm_getLayerInterface, [JR.lget(f, :geographicMapCellPosition)]))
            if (JR.lget(f, :layer) == AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()) do
                JR.lset(f, :layer, CollidableDestroyableDamageableLayer.jm_getNullInstance())
            else
                JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXY, [JR.call(JR.lget(f, :layer), :jm_getXP, []), JR.call(JR.lget(f, :layer), :jm_getYP, [])]))
            end
            JR.lset(f, :foundRTSLayer, JR.lget(f, :layer))
            JR.call(this, :jm_setSelectedRTSLayer, [JR.lget(f, :foundRTSLayer), JR.lget(f, :geographicMapCellPosition)])
        else
            JR.lset(f, :commonLabels, CommonLabels.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Off Of Map -"]), :jm_append, [JR.get(JR.lget(f, :commonLabels), :WIDTH_LABEL)]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getWidth, []))]), :jm_append, [JR.get(JR.lget(f, :commonLabels), :HEIGHT_LABEL)]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getHeight, []))]), :jm_toString, []), this, "select"])
        end
    end)
  end


  def jm_setSelectedRTSLayer(this, p_rtsLayer, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_setSelectedRTSLayer, [JR.lget(f, :rtsLayer)])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :geographicMapCellPosition, JR.call(JR.call(this, :jm_getSelectedRtsFormInput, []), :jm_getSelectedGeographicCellPosition, []))
        JR.lset(f, :geographicMapCompositeInterface, JR.call(JR.get(this, :gameCanvas), :jm_getLayerManager, []))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.lset(f, :allBinaryTiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.call(JR.lget(f, :graphics), :jm_setColor, [JR.call(JR.get(BasicColorFactory.jm_getInstance(), :GREEN), :jm_intValue, [])])
        JR.lset(f, :list, JR.call(JR.call(this, :jm_getSelectedBuildingPlayerGameInput, []), :jm_getPaintSelectedRTSLayersList, []))
        JR.lset(f, :width, 0)
        JR.lset(f, :height, 0)
        if (JR.call(JR.lget(f, :list), :jm_size, []) > 0) do
            JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
                JR.lset(f, :rtsLayer, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
                JR.lset(f, :width, JR.call(JR.lget(f, :rtsLayer), :jm_getWidth, []))
                JR.lset(f, :height, JR.call(JR.lget(f, :rtsLayer), :jm_getHeight, []))
                JR.call(JR.lget(f, :graphics), :jm_drawRect, [(JR.call(JR.lget(f, :rtsLayer), :jm_getXP, []) - JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getXP, [])), (JR.call(JR.lget(f, :rtsLayer), :jm_getYP, []) - JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getYP, [])), JR.lget(f, :width), JR.lget(f, :height)])
            end)
        else
            if (JR.lget(f, :geographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.lset(f, :point, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getPoint, []))
            JR.lset(f, :width, JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getCellWidth, []))
            JR.lset(f, :height, JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getCellHeight, []))
            JR.call(JR.lget(f, :graphics), :jm_drawRect, [(JR.call(JR.lget(f, :point), :jm_getX, []) - JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getXP, [])), (JR.call(JR.lget(f, :point), :jm_getY, []) - JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getYP, [])), JR.lget(f, :width), JR.lget(f, :height)])
        end
        end
    end)
  end


  def jm_updatePaintable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_getSelectedBuildingPlayerGameInput(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :selectedRTSLayerPlayerGameInput)})
    end)
  end


  def jm_getSelectedRtsFormInput(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :selectedRtsFormInput)})
    end)
  end


  def jm_setSelectedRtsFormInput(this, p_selectedRtsFormInput) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedRtsFormInput, p_selectedRtsFormInput)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["RTSFormInput: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :selectedRtsFormInput)])]), :jm_toString, []), this, "setSelectedRtsFormInput"])
        JR.put(this, :selectedRtsFormInput, JR.lget(f, :selectedRtsFormInput))
    end)
  end


  def jm_getRtsPlayerLayerInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :rtsPlayerLayerInterface)})
    end)
  end


  def jm_getRTSLayerInfoPaintable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :towerInfoPaintable)})
    end)
  end


  def jm_getMotionGestureInputList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :motionGestureInputList)})
    end)
  end


  def jm_getGameCanvas(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :gameCanvas)})
    end)
  end


  def jm_isIsSingleKeyProcessing(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :isSingleKeyProcessing)})
    end)
  end


  def jm_getScrollPlayerGameInput(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :scrollPlayerGameInput)})
    end)
  end
end


