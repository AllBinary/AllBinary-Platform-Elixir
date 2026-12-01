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
# package org.allbinary.game.layer.unit

defmodule UnitItemArrayFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [ItemArraySingletonFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_indexOf), do: BasicGameResources
  def jparam_type(_), do: nil

def jstatic_ITEMS(), do: JR.static_get(__MODULE__, :ITEMS, fn -> JR.get(CustomItemUtil.jm_getInstance(), :CUSTOM_ITEM_ARRAY) end)
  def jstatic_set_ITEMS(value), do: JR.static_put(__MODULE__, :ITEMS, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonSeps, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :resources, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.put(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :WHITE))
        
    nil
  end


  def jnew(p_resources) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resources)
    this
  end

  def jinit(this, p_resources) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :resources, p_resources)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :resources, JR.lget(f, :resources))
    end)
  end


  def jm_createFlagItem(this, p_flagResources, p_layerInterfaceFactoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :flagResources, p_flagResources)
      JR.lset(f, :layerInterfaceFactoryInterface, p_layerInterfaceFactoryInterface)
        JR.lset(f, :name, JR.get(JR.lget(f, :flagResources), :NAME))
        JR.lset(f, :index, JR.index_of(JR.lget(f, :name), JR.get(JR.get(this, :commonSeps), :SPACE)))
        if (JR.lget(f, :index) >= 0) do
            JR.lset(f, :name, JR.substring(JR.lget(f, :name), JR.lget(f, :index)))
        end
        throw({:jreturn, JR.call(this, :jm_createNamedFlagItem, [JR.lget(f, :flagResources), JR.lget(f, :name), JR.lget(f, :layerInterfaceFactoryInterface)])})
    end)
  end


  def jm_createNamedFlagItem(this, p_flagResources, p_name, p_layerInterfaceFactoryInterface) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :flagResources, p_flagResources)
      JR.lset(f, :name, p_name)
      JR.lset(f, :layerInterfaceFactoryInterface, p_layerInterfaceFactoryInterface)
        JR.lset(f, :IMAGE_CACHE, GameFeatureImageCacheFactory.jm_getInstance())
        JR.lset(f, :image, JR.call(JR.lget(f, :IMAGE_CACHE), :jm_getWithKey, [JR.get(JR.lget(f, :flagResources), :RESOURCE_ICON)]))
        JR.lset(f, :item, LayerInterfaceFactoryImageItem.jnew(JR.lget(f, :name), JR.lget(f, :image), ImageItem.jstatic_LAYOUT_DEFAULT(), JR.get(JR.lget(f, :flagResources), :NAME), JR.get(this, :basicColor), JR.afrom([RTSLayerTextAnimation.jnew(JR.get(RTSGameStrings.jm_getInstance(), :DRAGGABLE), JR.lget(f, :image))]), JR.lget(f, :layerInterfaceFactoryInterface)))
        throw({:jreturn, JR.lget(f, :item)})
    end)
  end


  def jm_getItems(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, UnitItemArrayFactory.jstatic_ITEMS()})
    end)
  end


  def jm_getResources(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :resources)})
    end)
  end


  def jm_indexOf(this, p_basicGameResources) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :basicGameResources, p_basicGameResources)
        JR.lset(f, :index, JR.int32(JR.alength(JR.get(this, :resources)) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            if (JR.aget(JR.get(this, :resources), JR.lget(f, :index)) == JR.lget(f, :basicGameResources)) do
                throw({:jreturn, JR.lget(f, :index)})
            end
        end)
        throw({:jreturn, -1})
    end)
  end
end


