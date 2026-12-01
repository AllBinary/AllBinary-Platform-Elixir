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

defmodule CompositeRTSFormInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RTSFormInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_setSelectedStickyItem), do: ABCustomItem
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rtsFormInputArray, nil)
    JR.put(this, :itemIndex, nil)
    JR.put(this, :isPrimaryWaypointCreator, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_groupInterface, p_isPrimaryWaypointCreator, p_itemIndex) when is_boolean(p_isPrimaryWaypointCreator) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_groupInterface, p_isPrimaryWaypointCreator, p_itemIndex)
    this
  end

  def jinit(this, p_groupInterface, p_isPrimaryWaypointCreator, p_itemIndex) when is_boolean(p_isPrimaryWaypointCreator) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :groupInterface, p_groupInterface)
      JR.lset(f, :isPrimaryWaypointCreator, p_isPrimaryWaypointCreator)
      JR.lset(f, :itemIndex, p_itemIndex)
        RTSFormInput.jinit(this, JR.lget(f, :groupInterface))
        CompositeRTSFormInput.jinitfields(this)
        JR.put(this, :itemIndex, JR.lget(f, :itemIndex))
        JR.put(this, :isPrimaryWaypointCreator, JR.lget(f, :isPrimaryWaypointCreator))
        JR.put(this, :rtsFormInputArray, JR.anew(2, nil))
        JR.aset(JR.get(this, :rtsFormInputArray), 0, WaypointRTSFormInput.jnew(JR.get(this, :groupInterfaceArray), JR.lget(f, :isPrimaryWaypointCreator)))
        JR.aset(JR.get(this, :rtsFormInputArray), 1, UnitRTSFormInput.jnew(JR.get(this, :groupInterfaceArray)))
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
        JR.lset(f, :size, JR.alength(JR.get(this, :rtsFormInputArray)))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.call(JR.aget(JR.get(this, :rtsFormInputArray), JR.lget(f, :index)), :jm_setAllBinaryGameLayerManager, [JR.lget(f, :allBinaryGameLayerManager)])
        end)
    end)
  end


  def jm_processAtPoint(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedRtsLayer, p_associatedRtsLayer)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :point, p_point)
        JR.lset(f, :scrollSelectionForm, JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_getCurrentScrollSelectionForm, []))
        JR.lset(f, :index, JR.call(JR.lget(f, :scrollSelectionForm), :jm_getSelectedIndexForPoint, [JR.lget(f, :point)]))
        if (JR.call(this, :jm_isStickyItemSelected, []) && (JR.lget(f, :associatedRtsLayer) == CollidableDestroyableDamageableLayer.jm_getNullInstance())) do
            if (JR.call(this, :jm_getSelectedStickyItemIndex, []) <= JR.aget(JR.get(this, :itemIndex), 0)) do
                JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_processAtPoint, [JR.lget(f, :associatedRtsLayer), JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :point)])
            end
        else
            if (JR.lget(f, :index) > JR.aget(JR.get(this, :itemIndex), 0)) do
            JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 1), :jm_processAtPoint, [JR.lget(f, :associatedRtsLayer), JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :point)])
        end
        end
    end)
  end


  def jm_processGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedRtsLayer, p_associatedRtsLayer)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :item, p_item)
      JR.lset(f, :index, p_index)
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.add(JR.get(CommonLabels.jm_getInstance(), :INDEX_LABEL), JR.lget(f, :index))) <> " > " <> JR.str(JR.aget(JR.get(this, :itemIndex), 0)), this, JR.get(JR.lget(f, :commonStrings), :PROCESS)])
        if (JR.call(this, :jm_isStickyItemSelected, []) && (JR.lget(f, :associatedRtsLayer) == CollidableDestroyableDamageableLayer.jm_getNullInstance())) do
            if (JR.call(this, :jm_getSelectedStickyItemIndex, []) <= JR.aget(JR.get(this, :itemIndex), 0)) do
                JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_processGameSpecific, [JR.lget(f, :associatedRtsLayer), JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :item), JR.lget(f, :index)])
            end
        else
            if (JR.lget(f, :index) > JR.aget(JR.get(this, :itemIndex), 0)) do
            JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 1), :jm_processGameSpecific, [JR.lget(f, :associatedRtsLayer), JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :item), JR.lget(f, :index)])
        end
        end
    end)
  end

  def jm_processGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processGameSpecific, [this, a1, a2, a3, a4, a5])


  def jm_processSticky(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedRtsLayer, p_associatedRtsLayer)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :point, p_point)
        throw({:jreturn, JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_processSticky, [JR.lget(f, :associatedRtsLayer), JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :point)])})
    end)
  end


  def jm_processStickyGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedRtsLayer, p_associatedRtsLayer)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :item, p_item)
      JR.lset(f, :index, p_index)
        JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_processStickyGameSpecific, [JR.lget(f, :associatedRtsLayer), JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :item), JR.lget(f, :index)])
    end)
  end

  def jm_processStickyGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processStickyGameSpecific, [this, a1, a2, a3, a4, a5])


  def jm_getSelectedStickyItemIndex(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_getSelectedStickyItemIndex, [])})
    end)
  end


  def jm_isStickyItemSelected(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_isStickyItemSelected, [])})
    end)
  end


  def jm_setStickyItemSelected(this, p_stickyItemSelected) when is_boolean(p_stickyItemSelected) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :stickyItemSelected, p_stickyItemSelected)
        JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_setStickyItemSelected, [JR.lget(f, :stickyItemSelected)])
    end)
  end

  def jm_setStickyItemSelected(this, a1), do: JR.scall(RTSFormInput, :jm_setStickyItemSelected, [this, a1])


  def jm_getSelectedStickyItem(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_getSelectedStickyItem, [])})
    end)
  end


  def jm_setSelectedStickyItem(this, p_selectedStickyItem) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedStickyItem, p_selectedStickyItem)
        JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_setSelectedStickyItem, [JR.lget(f, :selectedStickyItem)])
    end)
  end
end


