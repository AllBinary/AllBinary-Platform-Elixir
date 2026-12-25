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

  def jrc(), do: 1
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
        RTSFormInput.jinit(this, p_groupInterface)
        CompositeRTSFormInput.jinitfields(this)
        JR.rput(this, :itemIndex, p_itemIndex)
        JR.put(this, :isPrimaryWaypointCreator, p_isPrimaryWaypointCreator)
        JR.rput(this, :rtsFormInputArray, JR.anew(2, nil))
        JR.aset(JR.get(this, :rtsFormInputArray), 0, WaypointRTSFormInput.jnew(JR.get(this, :groupInterfaceArray), p_isPrimaryWaypointCreator))
        JR.aset(JR.get(this, :rtsFormInputArray), 1, UnitRTSFormInput.jnew(JR.get(this, :groupInterfaceArray)))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSFormInput, :jm_setAllBinaryGameLayerManager, [this, p_allBinaryGameLayerManager])
        l_geographicMapCompositeInterface = p_allBinaryGameLayerManager
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        l_size = JR.alength(JR.get(this, :rtsFormInputArray))
        (jloop_n81041 = fn jloop_n81041, l_index ->
          if (l_index < l_size) do
            JR.call(JR.aget(JR.get(this, :rtsFormInputArray), l_index), :jm_setAllBinaryGameLayerManager, [p_allBinaryGameLayerManager])
            jloop_n81041.(jloop_n81041, JR.int32(l_index + 1))
          end
        end
        jloop_n81041.(jloop_n81041, 0))
    end)
  end


  def jm_processAtPoint(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_scrollSelectionForm = JR.call(p_rtsPlayerLayerInterface, :jm_getCurrentScrollSelectionForm, [])
        l_index = JR.call(l_scrollSelectionForm, :jm_getSelectedIndexForPoint, [p_point])
        if (JR.call(this, :jm_isStickyItemSelected, []) && (p_associatedRtsLayer == CollidableDestroyableDamageableLayer.jm_getNullInstance())) do
            if (JR.call(this, :jm_getSelectedStickyItemIndex, []) <= JR.aget(JR.get(this, :itemIndex), 0)) do
                JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_processAtPoint, [p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point])
            end
        else
            if (l_index > JR.aget(JR.get(this, :itemIndex), 0)) do
            JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 1), :jm_processAtPoint, [p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point])
        end
        end
    end)
  end


  def jm_processGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :INDEX_LABEL)) <> JR.str(p_index) <> " > " <> JR.str(JR.aget(JR.get(this, :itemIndex), 0)), this, JR.get(l_commonStrings, :PROCESS)])
        if (JR.call(this, :jm_isStickyItemSelected, []) && (p_associatedRtsLayer == CollidableDestroyableDamageableLayer.jm_getNullInstance())) do
            if (JR.call(this, :jm_getSelectedStickyItemIndex, []) <= JR.aget(JR.get(this, :itemIndex), 0)) do
                JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_processGameSpecific, [p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index])
            end
        else
            if (p_index > JR.aget(JR.get(this, :itemIndex), 0)) do
            JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 1), :jm_processGameSpecific, [p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index])
        end
        end
    end)
  end

  def jm_processGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processGameSpecific, [this, a1, a2, a3, a4, a5])


  def jm_processSticky(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point) do
    _ = this
    JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_processSticky, [p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point])
  end


  def jm_processStickyGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_processStickyGameSpecific, [p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index])
    end)
  end

  def jm_processStickyGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processStickyGameSpecific, [this, a1, a2, a3, a4, a5])


  def jm_getSelectedStickyItemIndex(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_getSelectedStickyItemIndex, [])
  end


  def jm_isStickyItemSelected(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_isStickyItemSelected, [])
  end


  def jm_setStickyItemSelected(this, p_stickyItemSelected) when is_boolean(p_stickyItemSelected) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_setStickyItemSelected, [p_stickyItemSelected])
    end)
  end

  def jm_setStickyItemSelected(this, a1), do: JR.scall(RTSFormInput, :jm_setStickyItemSelected, [this, a1])


  def jm_getSelectedStickyItem(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_getSelectedStickyItem, [])
  end


  def jm_setSelectedStickyItem(this, p_selectedStickyItem) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :rtsFormInputArray), 0), :jm_setSelectedStickyItem, [p_selectedStickyItem])
    end)
  end
end


