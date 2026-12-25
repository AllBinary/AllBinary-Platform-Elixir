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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ItemArraySingletonFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_indexOf), do: BasicGameResources
  def jparam_type(_), do: nil

def jstatic_ITEMS(), do: JR.static_get(__MODULE__, :ITEMS, fn -> nil end)
  def jstatic_set_ITEMS(value), do: JR.static_put(__MODULE__, :ITEMS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ITEMS, fn -> jstatic_set_ITEMS(JR.get(CustomItemUtil.jm_getInstance(), :CUSTOM_ITEM_ARRAY)) end)
    end)
    nil
  end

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
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :WHITE))
        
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :resources, p_resources)
    end)
  end


  def jm_createFlagItem(this, p_flagResources, p_layerInterfaceFactoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :name, JR.get(p_flagResources, :NAME))
        l_index = JR.index_of(JR.lget(f, :name), JR.get(JR.get(this, :commonSeps), :SPACE))
        if (l_index >= 0) do
            JR.lset(f, :name, JR.substring(JR.lget(f, :name), l_index))
        end
        throw({:jreturn, JR.call(this, :jm_createNamedFlagItem, [p_flagResources, JR.lget(f, :name), p_layerInterfaceFactoryInterface])})
    end)
  end


  def jm_createNamedFlagItem(this, p_flagResources, p_name, p_layerInterfaceFactoryInterface) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_IMAGE_CACHE = GameFeatureImageCacheFactory.jm_getInstance()
        l_image = JR.call(l_IMAGE_CACHE, :jm_getWithKey, [JR.get(p_flagResources, :RESOURCE_ICON)])
        l_item = LayerInterfaceFactoryImageItem.jnew(p_name, l_image, MidpImageItem.jstatic_LAYOUT_DEFAULT(), JR.get(p_flagResources, :NAME), JR.get(this, :basicColor), JR.afrom([RTSLayerTextAnimation.jnew(JR.get(RTSGameStrings.jm_getInstance(), :DRAGGABLE), l_image)]), p_layerInterfaceFactoryInterface)
        throw({:jreturn, l_item})
    end)
  end


  def jm_getItems(this) do
    _ = this
    UnitItemArrayFactory.jstatic_ITEMS()
  end


  def jm_getResources(this) do
    _ = this
    JR.get(this, :resources)
  end


  def jm_indexOf(this, p_basicGameResources) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n76051 = fn jloop_n76051, l_index ->
          if (l_index >= 0) do
            if (JR.aget(JR.get(this, :resources), l_index) == p_basicGameResources) do
                throw({:jreturn, l_index})
            end
            jloop_n76051.(jloop_n76051, JR.int32(l_index - 1))
          end
        end
        jloop_n76051.(jloop_n76051, JR.int32(JR.alength(JR.get(this, :resources)) - 1)))
        throw({:jreturn, -1})
    end)
  end
end


