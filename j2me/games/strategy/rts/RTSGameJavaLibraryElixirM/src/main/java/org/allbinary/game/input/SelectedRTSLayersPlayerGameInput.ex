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

  def jrc(), do: 1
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
        JR.rput(this, :inputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        
        JR.put(this, :isSingleKeyProcessing, (JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_REPEAT_PRESS)]) || JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_PRESS)])))
        JR.rput(this, :selectedRTSLayersList, BasicArrayListD.jnew())
        JR.rput(this, :preSelectedRTSLayersList, BasicArrayListD.jnew())
        JR.rput(this, :paintSelectedRTSLayersList, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        
        
        
        
        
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
        PlayerGameInput.jinit(this, p_list, BasicArrayListD.jnew(), p_playerInputId)
        SelectedRTSLayersPlayerGameInput.jinitfields(this)
        JR.call(this, :jm_initInputProcessors, [])
        JR.rput(this, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
        JR.rput(this, :list, p_list)
        JR.rput(this, :selectRTSLayerVisitorInterface, JR.call(p_selectRTSLayerVisitorFactoryInterface, :jm_create, [this]))
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        JR.rput(this, :upgradeGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :UPGRADE), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :noMoneyGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NO_MONEY), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :downgradeGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :DOWNGRADE), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :PINK), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCompositeInterface = p_allBinaryGameLayerManager
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        JR.call(JR.get(this, :upgradeGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :noMoneyGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :downgradeGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_isSelected(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :selectedRTSLayersList), :jm_contains, [p_rtsLayer]) do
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
        (jloop_n85830 = fn jloop_n85830, l_index ->
          if (l_index >= 0) do
            l_rtsLayer = JR.call(JR.get(this, :selectedRTSLayersList), :jm_get, [l_index])
            if JR.call(l_rtsLayer, :jm_isUpgradeable, []) do
                l_capital = JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getCapital, [])
                l_upgradeCost = JR.call(l_rtsLayer, :jm_getUpgradeCost, [])
                if (l_upgradeCost <= JR.call(l_capital, :jm_getTotalMoney, [])) do
                    JR.lset(f, :anyChanged, true)
                    JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_add, [UpgradeSound.jm_getInstance()])
                    JR.call(l_rtsLayer, :jm_upgrade, [])
                    JR.call(l_capital, :jm_removeMoney, [l_upgradeCost])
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
            jloop_n85830.(jloop_n85830, JR.int32(l_index - 1))
          end
        end
        jloop_n85830.(jloop_n85830, JR.int32(JR.call(JR.get(this, :selectedRTSLayersList), :jm_size, []) - 1)))
        if JR.lget(f, :anyChanged) do
            l_rtsPlayerGameInput = (JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getPlayerGameInput, []))
            JR.call(l_rtsPlayerGameInput, :jm_updatePaintable, [])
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
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            l_rtsLayer = JR.call(JR.get(this, :selectedRTSLayersList), :jm_get, [JR.lget(f, :index)])
            if JR.call(l_rtsLayer, :jm_isDowngradeable, []) do
                JR.lset(f, :anyChanged, true)
                JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_add, [DowngradeSound.jm_getInstance()])
                l_downgradeCost = JR.call(l_rtsLayer, :jm_getDowngradeCost, [])
                JR.call(l_rtsLayer, :jm_downgrade, [])
                l_capital = JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getCapital, [])
                JR.call(l_capital, :jm_addMoney, [l_downgradeCost])
                if !JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :downgradeGameNotificationEvent)])
                end
            end
        end)
        if JR.lget(f, :anyChanged) do
            l_rtsPlayerGameInput = (JR.call(JR.get(this, :rtsPlayerLayerInterface), :jm_getPlayerGameInput, []))
            JR.call(l_rtsPlayerGameInput, :jm_updatePaintable, [])
        end
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_NUM1(), SelectedRTSLayersPlayerUpgradeGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_NUM3(), SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew(this))
        GameInputProcessorUtil.jm_init(JR.get(this, :inputProcessorArray))
    end)
  end


  def jm_processInputKey(this, p_key) when is_integer(p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :selectedRTSLayersList) != nil) do
            JR.call(JR.aget(JR.get(this, :inputProcessorArray), p_key), :jm_processEvent, [AllBinaryGameLayerManager.jm_getNullInstance(), GameKeyEvent.jstatic_NONE()])
        end
    end)
  end

  def jm_processInputKey(this, a1), do: JR.scall(PlayerGameInput, :jm_processInputKey, [this, a1])


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_size = JR.call(JR.get(this, :list), :jm_size, [])
            JR.lset(f, :key, 0)
            (jloop_n87649 = fn jloop_n87649, l_index ->
              if (l_index < l_size) do
                l_gameKeyEvent = JR.call(JR.get(this, :list), :jm_get, [l_index])
                JR.lset(f, :key, JR.call(l_gameKeyEvent, :jm_getKey, []))
                JR.call(this, :jm_processInputKey, [JR.lget(f, :key)])
                jloop_n87649.(jloop_n87649, JR.int32(l_index + 1))
              end
            end
            jloop_n87649.(jloop_n87649, 0))
            if JR.get(this, :isSingleKeyProcessing) do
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


  def jm_getSelectedBasicArrayList(this) do
    _ = this
    JR.get(this, :selectedRTSLayersList)
  end


  def jm_addSelectedRTSLayer(this, p_selectedLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :paintSelectedRTSLayersList, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        if (p_selectedLayer == CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.call(this, :jm_deselectAll, [])
            JR.call(JR.get(this, :selectedRTSLayersList), :jm_clear, [])
        else
            if !JR.call(JR.get(this, :selectedRTSLayersList), :jm_contains, [p_selectedLayer]) do
                JR.call(JR.get(this, :selectedRTSLayersList), :jm_add, [p_selectedLayer])
            end
        end
        JR.rput(this, :paintSelectedRTSLayersList, JR.get(this, :selectedRTSLayersList))
    end)
  end


  def jm_setSelectedRTSLayer(this, p_selectedLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Selected Layer: "])
        if (p_selectedLayer != nil) do
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_selectedLayer, :jm_getName, [])])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "setSelectedRTSLayer"])
        JR.rput(this, :paintSelectedRTSLayersList, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        JR.call(JR.get(this, :selectRTSLayerVisitorInterface), :jm_visit, [p_selectedLayer])
        JR.call(this, :jm_deselectAll, [])
        if (JR.call(JR.get(this, :selectedRTSLayersList), :jm_size, []) > 0) do
            JR.call(JR.call(this, :jm_getPreSelectedRTSLayersList, []), :jm_clear, [])
            l_tempList = JR.call(this, :jm_getPreSelectedRTSLayersList, [])
            JR.rput(this, :preSelectedRTSLayersList, JR.get(this, :selectedRTSLayersList))
            JR.rput(this, :selectedRTSLayersList, l_tempList)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Preselected: "]), :jm_append, [JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_toString, [])]), :jm_toString, []), this, "setSelectedRTSLayer"])
        end
        if (p_selectedLayer != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.call(JR.get(this, :selectedRTSLayersList), :jm_add, [p_selectedLayer])
        end
        JR.rput(this, :paintSelectedRTSLayersList, JR.get(this, :selectedRTSLayersList))
    end)
  end


  def jm_getLastSelectedRtsLayer(this) do
    JR.method(fn ->
      _ = this
      _ = nil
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
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Select all Preselected: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_toString, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selectAllPreselected"])
        (jloop_n89425 = fn jloop_n89425, l_index ->
          if (l_index >= 0) do
            l_rtsLayer = JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_get, [l_index])
            JR.call(l_rtsLayer, :jm_select, [])
            jloop_n89425.(jloop_n89425, JR.int32(l_index - 1))
          end
        end
        jloop_n89425.(jloop_n89425, JR.int32(JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_size, []) - 1)))
    end)
  end


  def jm_deselectAllPreselected(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Deselect all Preselected: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_toString, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "deselectAllPreselected"])
        (jloop_n89797 = fn jloop_n89797, l_index ->
          if (l_index >= 0) do
            l_rtsLayer = JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_get, [l_index])
            JR.call(l_rtsLayer, :jm_deselect, [])
            jloop_n89797.(jloop_n89797, JR.int32(l_index - 1))
          end
        end
        jloop_n89797.(jloop_n89797, JR.int32(JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_size, []) - 1)))
        JR.call(JR.get(this, :preSelectedRTSLayersList), :jm_clear, [])
    end)
  end


  def jm_deselectAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n90028 = fn jloop_n90028, l_index ->
          if (l_index >= 0) do
            l_rtsLayer = JR.call(JR.get(this, :selectedRTSLayersList), :jm_get, [l_index])
            JR.call(l_rtsLayer, :jm_deselect, [])
            jloop_n90028.(jloop_n90028, JR.int32(l_index - 1))
          end
        end
        jloop_n90028.(jloop_n90028, JR.int32(JR.call(JR.get(this, :selectedRTSLayersList), :jm_size, []) - 1)))
    end)
  end


  def jm_isAnyRTSLayerSelected(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :selectedRTSLayersList), :jm_size, []) == 0) do
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_getPaintSelectedRTSLayersList(this) do
    _ = this
    JR.get(this, :paintSelectedRTSLayersList)
  end


  def jm_getPreSelectedRTSLayersList(this) do
    _ = this
    JR.get(this, :preSelectedRTSLayersList)
  end
end


