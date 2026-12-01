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
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :groupCommonFactory, GroupCommonFactory.jm_getInstance())
        JR.put(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        JR.put(this, :newUnconstructedRTSLayerInterfaceArray, JR.anew(7, nil))
        
        JR.put(this, :selectedGeographicCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        
        
        JR.put(this, :selectedStickyItem, ABCustomItem.jm_getNullInstance())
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
      JR.lset(f, :groupInterfaceArray, p_groupInterfaceArray)
      JObject.jinit(this)
      jinitfields(this)
        JR.lset(f, :size, JR.alength(JR.get(this, :newUnconstructedRTSLayerInterfaceArray)))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :index), CollidableDestroyableDamageableLayer.jm_getNullInstance())
        end)
        JR.put(this, :groupInterfaceArray, JR.lget(f, :groupInterfaceArray))
        JR.call(JR.get(this, :hashtable), :jm_put, [JR.get(DirectionFactory.jm_getInstance(), :NAME), JR.get(DirectionFactory.jm_getInstance(), :DOWN)])
        if (JR.lget(f, :groupInterfaceArray) != nil) do
            JR.call(JR.get(this, :hashtable), :jm_put, [JR.get(JR.get(this, :groupCommonFactory), :ID), JR.lget(f, :groupInterfaceArray)])
        end
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        nil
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
        JR.lset(f, :index, JR.call(this, :jm_getIndexAt, [JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :point)]))
        if (JR.lget(f, :index) < 0) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :scrollSelectionForm, JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_getCurrentScrollSelectionForm, []))
        JR.lset(f, :item, JR.call(JR.lget(f, :scrollSelectionForm), :jm_get, [JR.lget(f, :index)]))
        if (JR.lget(f, :item) == nil) do
            throw({:jreturn, nil})
        end
        JR.call(this, :jm_processGameSpecific, [JR.lget(f, :associatedRtsLayer), JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :item), JR.lget(f, :index)])
    end)
  end


  def jm_process(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        JR.call(this, :jm_setAllBinaryGameLayerManager, [JR.lget(f, :layerManager)])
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
        nil
    end)
  end


  def jm_processSticky(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedRtsLayer, p_associatedRtsLayer)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :point, p_point)
        JR.lset(f, :index, JR.call(this, :jm_getIndexAt, [JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :point)]))
        if (JR.lget(f, :index) < 0) do
            throw({:jreturn, false})
        end
        JR.lset(f, :scrollSelectionForm, JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_getCurrentScrollSelectionForm, []))
        JR.lset(f, :item, JR.call(JR.lget(f, :scrollSelectionForm), :jm_get, [JR.lget(f, :index)]))
        if (JR.lget(f, :item) == nil) do
            throw({:jreturn, false})
        end
        JR.call(this, :jm_processStickyGameSpecific, [JR.lget(f, :associatedRtsLayer), JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :item), JR.lget(f, :index)])
        throw({:jreturn, true})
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
        nil
    end)
  end


  def jm_getItemAt(this, p_rtsPlayerLayerInterface, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :point, p_point)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Point: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :point)])]), :jm_toString, []), this, "getItemAt"])
        JR.lset(f, :scrollSelectionForm, JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_getCurrentScrollSelectionForm, []))
        throw({:jreturn, JR.call(JR.lget(f, :scrollSelectionForm), :jm_getSelectedItem, [JR.lget(f, :point)])})
    end)
  end


  def jm_getIndexAt(this, p_rtsPlayerLayerInterface, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :point, p_point)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Point: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :point)])]), :jm_toString, []), this, "getItemAt"])
        JR.lset(f, :scrollSelectionForm, JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_getCurrentScrollSelectionForm, []))
        throw({:jreturn, JR.call(JR.lget(f, :scrollSelectionForm), :jm_getSelectedIndexForPoint, [JR.lget(f, :point)])})
    end)
  end


  def jm_getInstance(this, p_layerManager, p_aItem, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :aItem, p_aItem)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :item, JR.lget(f, :aItem))
        JR.lset(f, :layerInterfaceFactoryInterface, JR.call(JR.lget(f, :item), :jm_getLayerInterfaceFactoryInterface, []))
        JR.lset(f, :cellPoint, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getPoint, []))
        if (JR.lget(f, :layerInterfaceFactoryInterface) != nil) do
            JR.call(JR.get(this, :hashtable), :jm_put, [AllBinaryGameLayerManager.jstatic_ID(), JR.lget(f, :layerManager)])
            throw({:jreturn, JR.call(JR.lget(f, :layerInterfaceFactoryInterface), :jm_getNextInstance, [JR.call(this, :jm_getHashtable, []), JR.call(JR.lget(f, :cellPoint), :jm_getX, []), JR.call(JR.lget(f, :cellPoint), :jm_getY, []), JR.call(JR.lget(f, :cellPoint), :jm_getZ, [])])})
        end
        throw({:jreturn, CollidableDestroyableDamageableLayer.jm_getNullInstance()})
    end)
  end


  def jm_getSelectedGeographicCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :selectedGeographicCellPosition)})
    end)
  end


  def jm_setSelectedGeographicCellPosition(this, p_selectedGeographicCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedGeographicCellPosition, p_selectedGeographicCellPosition)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Selected GeographicMapCellPosition: "]), :jm_append, [JR.call(JR.lget(f, :selectedGeographicCellPosition), :jm_toString, [])]), :jm_toString, []), this, "setSelectedGeographicCellPosition"])
        JR.put(this, :selectedGeographicCellPosition, JR.lget(f, :selectedGeographicCellPosition))
    end)
  end


  def jm_isStickyItemSelected(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :stickyItemSelected)})
    end)
  end


  def jm_setStickyItemSelected(this, p_stickyItemSelected) when is_boolean(p_stickyItemSelected) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :stickyItemSelected, p_stickyItemSelected)
        JR.put(this, :stickyItemSelected, JR.lget(f, :stickyItemSelected))
    end)
  end


  def jm_getSelectedStickyItem(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :selectedStickyItem)})
    end)
  end


  def jm_setSelectedStickyItem(this, p_selectedStickyItem) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedStickyItem, p_selectedStickyItem)
        JR.put(this, :selectedStickyItem, JR.lget(f, :selectedStickyItem))
    end)
  end


  def jm_getSelectedStickyItemIndex(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :selectedStickyItemIndex)})
    end)
  end


  def jm_setSelectedStickyItemIndex(this, p_selectedStickyItemIndex) when is_integer(p_selectedStickyItemIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedStickyItemIndex, p_selectedStickyItemIndex)
        JR.put(this, :selectedStickyItemIndex, JR.lget(f, :selectedStickyItemIndex))
    end)
  end


  def jm_getHashtable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :hashtable)})
    end)
  end
end


