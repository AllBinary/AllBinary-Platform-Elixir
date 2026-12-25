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
# package org.allbinary.game.init

defmodule BaseGameInitialization do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GameInitializationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_BASE_GAME_INITIALIZATION(), do: JR.static_get(__MODULE__, :NULL_BASE_GAME_INITIALIZATION, fn -> nil end)
  def jstatic_set_NULL_BASE_GAME_INITIALIZATION(value), do: JR.static_put(__MODULE__, :NULL_BASE_GAME_INITIALIZATION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_BASE_GAME_INITIALIZATION, fn -> jstatic_set_NULL_BASE_GAME_INITIALIZATION(BaseGameInitialization.jnew(JR.anew(0, nil), 0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :resourceInitializationArray, nil)
    JR.put(this, :portion, 0)
    JR.put(this, :initialized, false)
    JR.put(this, :EARLY_RESOURCES, 0)
    JR.put(this, :GAME_RESOURCES, 0)
    JR.put(this, :EARLY_CHANGABLE_RESOURCES, 0)
    JR.put(this, :GAME_CHANGABLE_RESOURCES, 0)
    JR.put(this, :gameInitialized, false)
    JR.put(this, :allLoaded, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.put(this, :EARLY_RESOURCES, 0)
        JR.put(this, :GAME_RESOURCES, 1)
        JR.put(this, :EARLY_CHANGABLE_RESOURCES, 2)
        JR.put(this, :GAME_CHANGABLE_RESOURCES, 3)
        
        
    nil
  end


  def jnew(p_resourceInitializationArray, p_portion) when is_integer(p_portion) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resourceInitializationArray, p_portion)
    this
  end

  def jinit(this, p_resourceInitializationArray, p_portion) when is_integer(p_portion) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :resourceInitializationArray, p_resourceInitializationArray)
        JR.put(this, :portion, p_portion)
    end)
  end


  def jm_initKey(this, p_portion) when is_integer(p_portion) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_initKeyMapping(this, p_abeClientInformation, p_portion) when is_integer(p_portion) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_isChangedFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :INPUT_MAPPING)]) do
            JR.call(JR.call(PlatformInputMappingFactory.jm_getInstance(), :jm_getPersistentInputMappingInstance, []), :jm_init, [p_abeClientInformation])
            JR.call(ProgressCanvasFactory.jm_getInstance(), :jm_addNormalPortion, [50, "Game Keys"])
            JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_remove, [JR.get(InputFeatureFactory.jm_getInstance(), :INPUT_MAPPING)])
        end
    end)
  end


  def jm_init(this, p_abeClientInformation, p_commandListener, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_resourceLoadingLevelFactory = ResourceLoadingLevelFactory.jm_getInstance()
        if (!JR.call(this, :jm_isInitialized, []) && (((p_level == JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_ALL), :jm_getLevel, [])) || (p_level == JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_EARLY), :jm_getLevel, []))))) do
            JR.lset(f, :localPortion, 40)
            if (p_level == JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_EARLY), :jm_getLevel, [])) do
                JR.lset(f, :localPortion, 8)
            end
            JR.call(this, :jm_setInitialized, [true])
            JR.call(this, :jm_initKey, [JR.call(this, :jm_getPortion, [])])
            JR.call(this, :jm_initKeyMapping, [p_abeClientInformation, JR.call(this, :jm_getPortion, [])])
            JR.call(GameKeyEventFactory.jm_getInstance(), :jm_init, [])
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.lget(f, :localPortion), "Game Key Events"])
            JR.call(BasicTouchInputFactory.jm_getInstance(), :jm_init, [JR.call(JR.call(PlatformInputMappingFactory.jm_getInstance(), :jm_getPersistentInputMappingInstance, []), :jm_getInputMapping, [])])
            CancelTouchButtonInputFactory.jm_getInstance()
            JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.lget(f, :localPortion), "Touch Input"])
            JR.call(CompleteMotionGestureInputToGameMotionGestureInput.jm_getInstance(), :jm_init, [])
            JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.lget(f, :localPortion), "Motion Input"])
            GameFeatureImageCacheFactory.jm_init()
            JR.call(l_progressCanvas, :jm_addNormalPortion, [JR.lget(f, :localPortion), "Image Cache"])
            JR.call(JR.aget(JR.get(this, :resourceInitializationArray), JR.get(this, :EARLY_RESOURCES)), :jm_init, [])
        end
    end)
  end


  def jm_resourceInitialization(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_resourceLoadingLevelFactory = ResourceLoadingLevelFactory.jm_getInstance()
        if (JR.call(this, :jm_resourceAnimationChange, []) && (p_level == JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_EARLY), :jm_getLevel, []))) do
            __MODULE__.jm_clearResources(this)
            JR.call(JR.aget(JR.get(this, :resourceInitializationArray), JR.get(this, :EARLY_CHANGABLE_RESOURCES)), :jm_init, [])
        end
        if (JR.call(this, :jm_resourceAnimationChange, []) && (p_level == JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_ALL), :jm_getLevel, []))) do
            if JR.get(this, :allLoaded) do
                __MODULE__.jm_clearResources(this)
            end
            if (JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_getList, []), :jm_size, []) == 0) do
                JR.call(JR.aget(JR.get(this, :resourceInitializationArray), JR.get(this, :EARLY_CHANGABLE_RESOURCES)), :jm_init, [])
            end
            JR.call(JR.aget(JR.get(this, :resourceInitializationArray), JR.get(this, :GAME_CHANGABLE_RESOURCES)), :jm_init, [])
            JR.put(this, :allLoaded, true)
        end
    end)
  end


  def jm_resourceAnimationChange(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_changedGameFeatureListener = ChangedGameFeatureListener.jm_getInstance()
        l_gameConfigurationCentral = GameConfigurationCentral.jm_getInstance()
        if JR.call(l_changedGameFeatureListener, :jm_isChangedGameConfiguration, [JR.get(l_gameConfigurationCentral, :SCALE)]) do
            throw({:jreturn, true})
        end
        if JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_isChangedFeature, [JR.get(MainFeatureFactory.jm_getInstance(), :STATIC)]) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_clearResources(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :allLoaded, false)
        GameFeatureImageCacheFactory.jm_releaseAll()
        l_featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance()
        JR.call(l_featuredAnimationInterfaceFactoryInterfaceFactory, :jm_clear, [])
        JR.call(FeaturedResourceRelativeRelationshipFactory.jm_getInstance(), :jm_clear, [])
    end)
  end


  def jm_setGameInitialized(this, p_gameInitialized) when is_boolean(p_gameInitialized) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :gameInitialized, p_gameInitialized)
    end)
  end


  def jm_isGameInitialized(this) do
    _ = this
    JR.get(this, :gameInitialized)
  end


  def jm_getPortion(this) do
    _ = this
    JR.get(this, :portion)
  end


  def jm_setInitialized(this, p_initialized) when is_boolean(p_initialized) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :initialized, p_initialized)
    end)
  end


  def jm_isInitialized(this) do
    _ = this
    JR.get(this, :initialized)
  end
end


