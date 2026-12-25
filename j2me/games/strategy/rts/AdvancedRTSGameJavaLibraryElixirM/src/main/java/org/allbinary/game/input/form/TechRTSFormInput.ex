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
# package org.allbinary.game.input.form

defmodule TechRTSFormInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RTSFormInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :EVENT, nil)
    JR.put(this, :noMoneyGameNotificationEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :EVENT, AllBinaryEventObject.jnew(this))
        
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
        TechRTSFormInput.jinitfields(this)
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        JR.rput(this, :noMoneyGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NO_MONEY), JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [2]), JR.get(l_basicColorFactory, :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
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
    end)
  end


  def jm_processGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSFormInput, :jm_process, [this, p_layerManager])
        l_commonStrings = CommonStrings.jm_getInstance()
        l_stringMaker = StringMaker.jnew()
        l_technologyRTSInterfaceImageItem = p_item
        l_rtsInterface = JR.call(l_technologyRTSInterfaceImageItem, :jm_getRtsInterface, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, ["isUpgradeable: "]), :jm_appendboolean, [JR.call(l_rtsInterface, :jm_isUpgradeable, [])]), :jm_toString, []), this, JR.get(l_commonStrings, :PROCESS)])
        if JR.call(l_rtsInterface, :jm_isUpgradeable, []) do
            l_cost = JR.call(l_rtsInterface, :jm_getUpgradeCost, [])
            l_capital = JR.call(p_rtsPlayerLayerInterface, :jm_getCapital, [])
            JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_appendint, [l_cost]), :jm_append, ["<="]), :jm_appendint, [JR.call(l_capital, :jm_getTotalMoney, [])]), :jm_toString, []), this, JR.get(l_commonStrings, :PROCESS)])
            if (l_cost <= JR.call(l_capital, :jm_getTotalMoney, [])) do
                JR.call(p_rtsPlayerLayerInterface, :jm_add, [BuildingSound.jm_getInstance()])
                JR.call(l_capital, :jm_removeMoney, [l_cost])
                JR.call(l_rtsInterface, :jm_upgrade, [])
                JR.call(l_technologyRTSInterfaceImageItem, :jm_update, [])
                JR.call(TechEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :EVENT)])
            else
                JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
                if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :noMoneyGameNotificationEvent)])
                end
            end
        end
    end)
  end

  def jm_processGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processGameSpecific, [this, a1, a2, a3, a4, a5])
end


