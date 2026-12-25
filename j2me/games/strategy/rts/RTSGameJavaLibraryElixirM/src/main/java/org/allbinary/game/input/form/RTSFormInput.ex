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
# package org.allbinary.game.input.form

defmodule RTSFormInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_process), do: AllBinaryLayerManager
  def jparam_type(:jm_setSelectedGeographicCellPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_setSelectedStickyItem), do: ABCustomItem
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :groupCommonFactory, nil)
    JR.put(this, :hashtable, nil)
    JR.put(this, :newUnconstructedRTSLayerInterfaceArray, nil)
    JR.put(this, :groupInterfaceArray, nil)
    JR.put(this, :selectedGeographicCellPosition, nil)
    JR.put(this, :stickyItemSelected, false)
    JR.put(this, :selectedStickyItemIndex, 0)
    JR.put(this, :selectedStickyItem, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :groupCommonFactory, GroupCommonFactory.jm_getInstance())
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        JR.rput(this, :newUnconstructedRTSLayerInterfaceArray, JR.anew(7, nil))
        
        JR.rput(this, :selectedGeographicCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        
        
        JR.rput(this, :selectedStickyItem, ABCustomItem.jm_getNullInstance())
    nil
  end


  def jnew(p_groupInterfaceArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_groupInterfaceArray)
    this
  end

  def jinit(this, p_groupInterfaceArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_size = JR.alength(JR.get(this, :newUnconstructedRTSLayerInterfaceArray))
        (jloop_n83760 = fn jloop_n83760, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), l_index, CollidableDestroyableDamageableLayer.jm_getNullInstance())
            jloop_n83760.(jloop_n83760, JR.int32(l_index + 1))
          end
        end
        jloop_n83760.(jloop_n83760, 0))
        JR.rput(this, :groupInterfaceArray, p_groupInterfaceArray)
        JR.call(JR.get(this, :hashtable), :jm_put, [JR.get(DirectionFactory.jm_getInstance(), :NAME), JR.get(DirectionFactory.jm_getInstance(), :DOWN)])
        if (p_groupInterfaceArray != nil) do
            JR.call(JR.get(this, :hashtable), :jm_put, [JR.get(JR.get(this, :groupCommonFactory), :ID), p_groupInterfaceArray])
        end
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processAtPoint(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(this, :jm_getIndexAt, [p_rtsPlayerLayerInterface, p_point])
        if (l_index < 0) do
            throw({:jreturn, nil})
        end
        l_scrollSelectionForm = JR.call(p_rtsPlayerLayerInterface, :jm_getCurrentScrollSelectionForm, [])
        l_item = JR.call(l_scrollSelectionForm, :jm_get, [l_index])
        if (l_item == nil) do
            throw({:jreturn, nil})
        end
        JR.call(this, :jm_processGameSpecific, [p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, l_item, l_index])
    end)
  end


  def jm_process(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setAllBinaryGameLayerManager, [p_layerManager])
    end)
  end


  def jm_processGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processSticky(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(this, :jm_getIndexAt, [p_rtsPlayerLayerInterface, p_point])
        if (l_index < 0) do
            throw({:jreturn, false})
        end
        l_scrollSelectionForm = JR.call(p_rtsPlayerLayerInterface, :jm_getCurrentScrollSelectionForm, [])
        l_item = JR.call(l_scrollSelectionForm, :jm_get, [l_index])
        if (l_item == nil) do
            throw({:jreturn, false})
        end
        JR.call(this, :jm_processStickyGameSpecific, [p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, l_item, l_index])
        throw({:jreturn, true})
    end)
  end


  def jm_processStickyGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getItemAt(this, p_rtsPlayerLayerInterface, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Point: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_point])]), :jm_toString, []), this, "getItemAt"])
        l_scrollSelectionForm = JR.call(p_rtsPlayerLayerInterface, :jm_getCurrentScrollSelectionForm, [])
        throw({:jreturn, JR.call(l_scrollSelectionForm, :jm_getSelectedItem, [p_point])})
    end)
  end


  def jm_getIndexAt(this, p_rtsPlayerLayerInterface, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Point: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_point])]), :jm_toString, []), this, "getItemAt"])
        l_scrollSelectionForm = JR.call(p_rtsPlayerLayerInterface, :jm_getCurrentScrollSelectionForm, [])
        throw({:jreturn, JR.call(l_scrollSelectionForm, :jm_getSelectedIndexForPoint, [p_point])})
    end)
  end


  def jm_getInstance(this, p_layerManager, p_aItem, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_item = p_aItem
        l_layerInterfaceFactoryInterface = JR.call(l_item, :jm_getLayerInterfaceFactoryInterface, [])
        l_cellPoint = JR.call(p_geographicMapCellPosition, :jm_getPoint, [])
        if (l_layerInterfaceFactoryInterface != nil) do
            JR.call(JR.get(this, :hashtable), :jm_put, [AllBinaryGameLayerManager.jstatic_ID(), p_layerManager])
            throw({:jreturn, JR.call(l_layerInterfaceFactoryInterface, :jm_getNextInstance, [JR.call(this, :jm_getHashtable, []), JR.call(l_cellPoint, :jm_getX, []), JR.call(l_cellPoint, :jm_getY, []), JR.call(l_cellPoint, :jm_getZ, [])])})
        end
        throw({:jreturn, CollidableDestroyableDamageableLayer.jm_getNullInstance()})
    end)
  end


  def jm_getSelectedGeographicCellPosition(this) do
    _ = this
    JR.get(this, :selectedGeographicCellPosition)
  end


  def jm_setSelectedGeographicCellPosition(this, p_selectedGeographicCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Selected GeographicMapCellPosition: "]), :jm_append, [JR.call(p_selectedGeographicCellPosition, :jm_toString, [])]), :jm_toString, []), this, "setSelectedGeographicCellPosition"])
        JR.rput(this, :selectedGeographicCellPosition, p_selectedGeographicCellPosition)
    end)
  end


  def jm_isStickyItemSelected(this) do
    _ = this
    JR.get(this, :stickyItemSelected)
  end


  def jm_setStickyItemSelected(this, p_stickyItemSelected) when is_boolean(p_stickyItemSelected) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :stickyItemSelected, p_stickyItemSelected)
    end)
  end


  def jm_getSelectedStickyItem(this) do
    _ = this
    JR.get(this, :selectedStickyItem)
  end


  def jm_setSelectedStickyItem(this, p_selectedStickyItem) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :selectedStickyItem, p_selectedStickyItem)
    end)
  end


  def jm_getSelectedStickyItemIndex(this) do
    _ = this
    JR.get(this, :selectedStickyItemIndex)
  end


  def jm_setSelectedStickyItemIndex(this, p_selectedStickyItemIndex) when is_integer(p_selectedStickyItemIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :selectedStickyItemIndex, p_selectedStickyItemIndex)
    end)
  end


  def jm_getHashtable(this) do
    _ = this
    JR.get(this, :hashtable)
  end
end


