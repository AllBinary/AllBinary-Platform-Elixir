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
        JR.put(this, :EVENT, AllBinaryEventObject.jnew(this))
        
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
      JR.lset(f, :groupInterface, p_groupInterface)
        RTSFormInput.jinit(this, JR.lget(f, :groupInterface))
        TechRTSFormInput.jinitfields(this)
        JR.lset(f, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.put(this, :noMoneyGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NO_MONEY), JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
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
        JR.call(JR.get(this, :noMoneyGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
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
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        JR.lset(f, :stringMaker, StringMaker.jnew())
        JR.lset(f, :technologyRTSInterfaceImageItem, JR.lget(f, :item))
        JR.lset(f, :rtsInterface, JR.call(JR.lget(f, :technologyRTSInterfaceImageItem), :jm_getRtsInterface, []))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.lget(f, :stringMaker), :jm_append, ["isUpgradeable: "]), :jm_appendboolean, [JR.call(JR.lget(f, :rtsInterface), :jm_isUpgradeable, [])]), :jm_toString, []), this, JR.get(JR.lget(f, :commonStrings), :PROCESS)])
        if JR.call(JR.lget(f, :rtsInterface), :jm_isUpgradeable, []) do
            JR.lset(f, :cost, JR.call(JR.lget(f, :rtsInterface), :jm_getUpgradeCost, []))
            JR.lset(f, :capital, JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_getCapital, []))
            JR.call(JR.lget(f, :stringMaker), :jm_delete, [0, JR.call(JR.lget(f, :stringMaker), :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.lget(f, :stringMaker), :jm_appendint, [JR.lget(f, :cost)]), :jm_append, ["<="]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :capital), :jm_getTotalMoney, []))]), :jm_toString, []), this, JR.get(JR.lget(f, :commonStrings), :PROCESS)])
            if (JR.lget(f, :cost) <= JR.call(JR.lget(f, :capital), :jm_getTotalMoney, [])) do
                JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [BuildingSound.jm_getInstance()])
                JR.call(JR.lget(f, :capital), :jm_removeMoney, [JR.lget(f, :cost)])
                JR.call(JR.lget(f, :rtsInterface), :jm_upgrade, [])
                JR.call(JR.lget(f, :technologyRTSInterfaceImageItem), :jm_update, [])
                JR.call(TechEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :EVENT)])
            else
                JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
                if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :noMoneyGameNotificationEvent)])
                end
            end
        end
    end)
  end

  def jm_processGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processGameSpecific, [this, a1, a2, a3, a4, a5])
end


