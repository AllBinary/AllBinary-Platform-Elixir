#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.layer.resources

defmodule OnDemandLoader do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :onDemandResourcesFactory, nil)
    JR.put(this, :gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, nil)
    JR.put(this, :resourceAnimationInterfaceFactoryInterfaceFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_onDemandResourcesFactory, p_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, p_resourceAnimationInterfaceFactoryInterfaceFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_onDemandResourcesFactory, p_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, p_resourceAnimationInterfaceFactoryInterfaceFactory)
    this
  end

  def jinit(this, p_onDemandResourcesFactory, p_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, p_resourceAnimationInterfaceFactoryInterfaceFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :onDemandResourcesFactory, p_onDemandResourcesFactory)
        JR.rput(this, :gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, p_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory)
        JR.rput(this, :resourceAnimationInterfaceFactoryInterfaceFactory, p_resourceAnimationInterfaceFactoryInterfaceFactory)
    end)
  end


  def jm_init(this, p_imageCache, p_level, p_loadingString) when is_integer(p_level) and (is_binary(p_loadingString) or is_nil(p_loadingString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_resourceLoadingLevelFactory = ResourceLoadingLevelFactory.jm_getInstance()
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(MainFeatureFactory.jm_getInstance(), :LOAD_ALL)]) do
            if JR.call(JR.get(this, :resourceAnimationInterfaceFactoryInterfaceFactory), :jm_isInitialized, []) do
                throw({:jreturn, nil})
            end
            __MODULE__.jm_initAll(this, p_imageCache, p_loadingString)
        else
            if (p_level != JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_ALL), :jm_getLevel, [])) do
            l_layerPlacementInterfaceBasicArrayListFactoryInterface = JR.call(JR.get(this, :gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory), :jm_getInstance, [p_level])
            __MODULE__.jm_initLevel(this, l_layerPlacementInterfaceBasicArrayListFactoryInterface, p_imageCache, p_level, p_loadingString)
        end
        end
    end)
  end


  def jm_initAll(this, p_imageCache, p_loadingString) when (is_binary(p_loadingString) or is_nil(p_loadingString)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        l_portion = 120
        JR.lset(f, :onDemandResources, nil)
        JR.lset(f, :onDemandIndex, JR.call(JR.get(this, :onDemandResourcesFactory), :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :onDemandIndex, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :onDemandResources, JR.call(JR.get(this, :onDemandResourcesFactory), :jm_remove, [JR.lget(f, :onDemandIndex)]))
            if (JR.lget(f, :onDemandResources) != OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES()) do
                JR.lset(f, :index, JR.call(JR.lget(f, :onDemandResources), :jm_initAt, [p_imageCache, JR.get(this, :resourceAnimationInterfaceFactoryInterfaceFactory), l_portion, p_loadingString, JR.lget(f, :index)]))
            end
        end)
    end)
  end


  def jm_initLevel(this, p_layerPlacementInterfaceBasicArrayListFactoryInterface, p_imageCache, p_level, p_loadingString) when is_integer(p_level) and (is_binary(p_loadingString) or is_nil(p_loadingString)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        l_portion = 120
        JR.lset(f, :index, 0)
        l_onDemandArray = JR.call(p_layerPlacementInterfaceBasicArrayListFactoryInterface, :jm_getOnDemandResources, [])
        PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(l_commonStrings, :START)]), :jm_appendint, [JR.alength(l_onDemandArray)]), :jm_toString, []), this, "initLevel")
        JR.lset(f, :onDemandResources, nil)
        JR.lset(f, :onDemandIndex, JR.alength(l_onDemandArray))
        JR.jfor(fn -> (JR.lpreinc(f, :onDemandIndex, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :onDemandResources, JR.call(JR.get(this, :onDemandResourcesFactory), :jm_remove, [JR.aget(l_onDemandArray, JR.lget(f, :onDemandIndex))]))
            if (JR.lget(f, :onDemandResources) != OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES()) do
                JR.lset(f, :index, JR.call(JR.lget(f, :onDemandResources), :jm_initAt, [p_imageCache, JR.get(this, :resourceAnimationInterfaceFactoryInterfaceFactory), l_portion, p_loadingString, JR.lget(f, :index)]))
            end
        end)
    end)
  end
end


