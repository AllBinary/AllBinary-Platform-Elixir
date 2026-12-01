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

defmodule SelectedRTSLayersPlayerGameInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: PlayerGameInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_isSelected), do: RTSLayer
  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(:jm_addSelectedRTSLayer), do: RTSLayer
  def jparam_type(:jm_setSelectedRTSLayer), do: CollidableDestroyableDamageableLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :inputProcessorArray, nil)
    JR.put(this, :list, nil)
    JR.put(this, :isSingleKeyProcessing, false)
    JR.put(this, :selectedRTSLayersList, nil)
    JR.put(this, :preSelectedRTSLayersList, nil)
    JR.put(this, :paintSelectedRTSLayersList, nil)
    JR.put(this, :rtsPlayerLayerInterface, nil)
    JR.put(this, :selectRTSLayerVisitorInterface, nil)
    JR.put(this, :upgradeGameNotificationEvent, nil)
    JR.put(this, :noMoneyGameNotificationEvent, nil)
    JR.put(this, :downgradeGameNotificationEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :inputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        
        JR.put(this, :isSingleKeyProcessing, (JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_REPEAT_PRESS)]) || JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_PRESS)])))
        JR.put(this, :selectedRTSLayersList, BasicArrayListD.jnew())
        JR.put(this, :preSelectedRTSLayersList, BasicArrayListD.jnew())
        JR.put(this, :paintSelectedRTSLayersList, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        
        
        
        
        
    nil
  end


  def jnew(p_towerInfoPaintable, p_rtsPlayerLayerInterface, p_list, p_playerInputId, p_selectRTSLayerVisitorFactoryInterface) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_towerInfoPaintable, p_rtsPlayerLayerInterface, p_list, p_playerInputId, p_selectRTSLayerVisitorFactoryInterface)
    this
  end

  def jinit(this, p_towerInfoPaintable, p_rtsPlayerLayerInterface, p_list, p_playerInputId, p_selectRTSLayerVisitorFactoryInterface) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :towerInfoPaintable, p_towerInfoPaintable)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :list, p_list)
      JR.lset(f, :playerInputId, p_playerInputId)
      JR.lset(f, :selectRTSLayerVisitorFactoryInterface, p_selectRTSLayerVisitorFactoryInterface)
        PlayerGameInput.jinit(this, JR.lget(f, :list), BasicArrayListD.jnew(), JR.lget(f, :playerInputId))
        SelectedRTSLayersPlayerGameInput.jinitfields(this)
        JR.call(this, :jm_initInputProcessors, [])
        JR.put(this, :rtsPlayerLayerInterface, JR.lget(f, :rtsPlayerLayerInterface))
        JR.put(this, :list, JR.lget(f, :list))
        JR.put(this, :selectRTSLayerVisitorInterface, JR.call(JR.lget(f, :selectRTSLayerVisitorFactoryInterface), :jm_create, [this]))
        JR.lset(f, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.lset(f, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.put(this, :upgradeGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :UPGRADE), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :noMoneyGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NO_MONEY), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :downgradeGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :DOWNGRADE), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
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
        JR.call(JR.get(this, :upgradeGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :noMoneyGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :downgradeGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_isSelected(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        if JR.call(JR.get(this, :selectedRTSLayersList), :jm_contains, [JR.lget(f, :rtsLayer)]) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_upgrade(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :anyChanged, false)
        JR.lset(f, :index, JR.int32(JR.call(JR.get(this, :selectedRTSLayersList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :rtsLayer, JR.call(JR.get(this, :selectedRTSLayersList), :jm_get, [JR.lget(f, :index)]))
            if JR.call(JR.lget(f, :rtsLayer), :jm_isUpgradeable, []) do
                JR.lset(f, :capital, JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getCapital, []))
                JR.lset(f, :upgradeCost, JR.call(JR.lget(f, :rtsLayer), :jm_getUpgradeCost, []))
                if (JR.lget(f, :upgradeCost) <= JR.call(JR.lget(f, :capital), :jm_getTotalMoney, [])) do
                    JR.lset(f, :anyChanged, true)
                    JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_add, [UpgradeSound.jm_getInstance()])
                    JR.call(JR.lget(f, :rtsLayer), :jm_upgrade, [])
                    JR.call(JR.lget(f, :capital), :jm_removeMoney, [JR.lget(f, :upgradeCost)])
                    if !JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                        JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :upgradeGameNotificationEvent)])
                    end
                else
                    JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
                    if !JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                        JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :noMoneyGameNotificationEvent)])
                    end
                end
            end
        end)
        if JR.lget(f, :anyChanged) do
            JR.lset(f, :rtsPlayerGameInput, (JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getPlayerGameInput, [])))
            JR.call(JR.lget(f, :rtsPlayerGameInput), :jm_updatePaintable, [])
        end
    end)
  end


  def jm_downgrade(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :anyChanged, false)
        JR.lset(f, :index, JR.call(JR.get(this, :selectedRTSLayersList), :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :rtsLayer, JR.call(JR.get(this, :selectedRTSLayersList), :jm_get, [JR.lget(f, :index)]))
            if JR.call(JR.lget(f, :rtsLayer), :jm_isDowngradeable, []) do
                JR.lset(f, :anyChanged, true)
                JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_add, [DowngradeSound.jm_getInstance()])
                JR.lset(f, :downgradeCost, JR.call(JR.lget(f, :rtsLayer), :jm_getDowngradeCost, []))
                JR.call(JR.lget(f, :rtsLayer), :jm_downgrade, [])
                JR.lset(f, :capital, JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getCapital, []))
                JR.call(JR.lget(f, :capital), :jm_addMoney, [JR.lget(f, :downgradeCost)])
                if !JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :downgradeGameNotificationEvent)])
                end
            end
        end)
        if JR.lget(f, :anyChanged) do
            JR.lset(f, :rtsPlayerGameInput, (JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getPlayerGameInput, [])))
            JR.call(JR.lget(f, :rtsPlayerGameInput), :jm_updatePaintable, [])
        end
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_KEY_NUM1(), SelectedRTSLayersPlayerUpgradeGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_KEY_NUM3(), SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew(this))
        GameInputProcessorUtil.jm_init(JR.get(this, :inputProcessorArray))
    end)
  end


  def jm_processInputKey(this, p_key) when is_integer(p_key) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :key, p_key)
        if (JR.get(this, :selectedRTSLayersList) != nil) do
            JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.lget(f, :key)), :jm_processEvent, [AllBinaryGameLayerManager.jm_getNullInstance(), GameKeyEvent.jstatic_NONE()])
        end
    end)
  end

  def jm_processInputKey(this, a1), do: JR.scall(PlayerGameInput, :jm_processInputKey, [this, a1])


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        try do
            JR.lset(f, :size, JR.call(JR.get(this, :list), :jm_size, []))
            JR.lset(f, :key, 0)
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :gameKeyEvent, JR.call(JR.get(this, :list), :jm_get, [JR.lget(f, :index)]))
                JR.lset(f, :key, JR.call(JR.lget(f, :gameKeyEvent), :jm_getKey, []))
                JR.call(this, :jm_processInputKey, [JR.lget(f, :key)])
            end)
            if JR.get(this, :isSingleKeyProcessing) do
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


  def jm_getSelectedBasicArrayList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :selectedRTSLayersList)})
    end)
  end


  def jm_addSelectedRTSLayer(this, p_selectedLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedLayer, p_selectedLayer)
        JR.put(this, :paintSelectedRTSLayersList, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        if (JR.lget(f, :selectedLayer) == CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.call(this, :jm_deselectAll, [])
            JR.call(JR.get(this, :selectedRTSLayersList), :jm_clear, [])
        else
            if !JR.call(JR.get(this, :selectedRTSLayersList), :jm_contains, [JR.lget(f, :selectedLayer)]) do
                JR.call(JR.get(this, :selectedRTSLayersList), :jm_add, [JR.lget(f, :selectedLayer)])
            end
        end
        JR.put(this, :paintSelectedRTSLayersList, JR.get(this, :selectedRTSLayersList))
    end)
  end


  def jm_setSelectedRTSLayer(this, p_selectedLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedLayer, p_selectedLayer)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Selected Layer: "])
        if (JR.lget(f, :selectedLayer) != nil) do
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :selectedLayer), :jm_getName, [])])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "setSelectedRTSLayer"])
        JR.put(this, :paintSelectedRTSLayersList, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        JR.call(JR.get(this, :selectRTSLayerVisitorInterface), :jm_visit, [JR.lget(f, :selectedLayer)])
        JR.call(this, :jm_deselectAll, [])
        if (JR.call(JR.get(this, :selectedRTSLayersList), :jm_size, []) > 0) do
            JR.call(JR.call(this, :jm_getPreSelectedRTSLayersList, []), :jm_clear, [])
            JR.lset(f, :tempList, JR.call(this, :jm_getPreSelectedRTSLayersList, []))
            JR.put(this, :preSelectedRTSLayersList, JR.get(this, :selectedRTSLayersList))
            JR.put(this, :selectedRTSLayersList, JR.lget(f, :tempList))
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Preselected: "]), :jm_append, [JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_toString, [])]), :jm_toString, []), this, "setSelectedRTSLayer"])
        end
        if (JR.lget(f, :selectedLayer) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.call(JR.get(this, :selectedRTSLayersList), :jm_add, [JR.lget(f, :selectedLayer)])
        end
        JR.put(this, :paintSelectedRTSLayersList, JR.get(this, :selectedRTSLayersList))
    end)
  end


  def jm_getLastSelectedRtsLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(this, :jm_isAnyRTSLayerSelected, []) do
            throw({:jreturn, JR.call(JR.get(this, :selectedRTSLayersList), :jm_get, [JR.int32(JR.call(JR.get(this, :selectedRTSLayersList), :jm_size, []) - 1)])})
        else
            throw({:jreturn, CollidableDestroyableDamageableLayer.jm_getNullInstance()})
        end
    end)
  end


  def jm_selectAllPreselected(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Select all Preselected: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_toString, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selectAllPreselected"])
        JR.lset(f, :index, JR.int32(JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :rtsLayer, JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_get, [JR.lget(f, :index)]))
            JR.call(JR.lget(f, :rtsLayer), :jm_select, [])
        end)
    end)
  end


  def jm_deselectAllPreselected(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Deselect all Preselected: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_toString, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "deselectAllPreselected"])
        JR.lset(f, :index, JR.int32(JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :rtsLayer, JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_get, [JR.lget(f, :index)]))
            JR.call(JR.lget(f, :rtsLayer), :jm_deselect, [])
        end)
        JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_clear, [])
    end)
  end


  def jm_deselectAll(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.int32(JR.call(JR.get(this, :selectedRTSLayersList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :rtsLayer, JR.call(JR.get(this, :selectedRTSLayersList), :jm_get, [JR.lget(f, :index)]))
            JR.call(JR.lget(f, :rtsLayer), :jm_deselect, [])
        end)
    end)
  end


  def jm_isAnyRTSLayerSelected(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.call(JR.get(this, :selectedRTSLayersList), :jm_size, []) == 0) do
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_getPaintSelectedRTSLayersList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :paintSelectedRTSLayersList)})
    end)
  end


  def jm_getPreSelectedRTSLayersList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :preSelectedRTSLayersList)})
    end)
  end
end


