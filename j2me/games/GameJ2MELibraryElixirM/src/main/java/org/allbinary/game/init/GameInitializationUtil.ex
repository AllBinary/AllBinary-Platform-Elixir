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

defmodule GameInitializationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GameInitializationUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :EVENT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :EVENT, GameInitializedEvent.jnew(this))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_initDemo(this, p_abeClientInformation, p_canvas, p_gameInitializationInterfaceFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_mainFeatureFactory = MainFeatureFactory.jm_getInstance()
        if JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_isChangedFeature, [JR.get(l_mainFeatureFactory, :STATIC)]) do
            l_gameInitializationInterface = JR.call(p_gameInitializationInterfaceFactoryInterface, :jm_getInstance, [])
            l_features = Features.jm_getInstance()
            if JR.call(l_features, :jm_isFeature, [JR.get(l_mainFeatureFactory, :LOAD_ALL)]) do
                __MODULE__.jm_initGame(this, p_abeClientInformation, p_canvas, p_gameInitializationInterfaceFactoryInterface)
            else
                if JR.call(l_features, :jm_isFeature, [JR.get(l_mainFeatureFactory, :LOAD_ONDEMAND)]) do
                l_resourceLoadingLevelFactory = ResourceLoadingLevelFactory.jm_getInstance()
                JR.call(l_gameInitializationInterface, :jm_init, [p_abeClientInformation, JR.call(p_canvas, :jm_getCustomCommandListener, []), JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_EARLY), :jm_getLevel, [])])
                JR.call(JR.get(this, :EVENT), :jm_setResourceLoadingLevel, [JR.get(l_resourceLoadingLevelFactory, :LOAD_EARLY)])
            else
                throw({:jexception, JR.exception("Exception", "No Loading Feature Available")})
            end
            end
            JR.call(GameInitializedEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :EVENT)])
        end
    end)
  end


  def jm_initGame(this, p_abeClientInformation, p_canvas, p_gameInitializationInterfaceFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_isChangedFeature, [JR.get(MainFeatureFactory.jm_getInstance(), :STATIC)]) do
            l_gameInitializationInterface = JR.call(p_gameInitializationInterfaceFactoryInterface, :jm_getInstance, [])
            l_resourceLoadingLevelFactory = ResourceLoadingLevelFactory.jm_getInstance()
            JR.call(l_gameInitializationInterface, :jm_init, [p_abeClientInformation, JR.call(p_canvas, :jm_getCustomCommandListener, []), JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_ALL), :jm_getLevel, [])])
            JR.call(JR.get(this, :EVENT), :jm_setResourceLoadingLevel, [JR.get(l_resourceLoadingLevelFactory, :LOAD_ALL)])
            JR.call(GameInitializedEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :EVENT)])
            JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_remove, [JR.get(MainFeatureFactory.jm_getInstance(), :STATIC)])
        end
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GameInitializationUtil.jstatic_instance()
  end
end


