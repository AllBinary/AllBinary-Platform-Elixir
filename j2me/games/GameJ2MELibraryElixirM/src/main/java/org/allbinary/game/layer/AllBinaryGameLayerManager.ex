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
# package org.allbinary.game.layer

defmodule AllBinaryGameLayerManager do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryLayerManager
  def jstatic_method?(:jm_getNullInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBackgroundBasicColor), do: BasicColor
  def jparam_type(:jm_setForegroundBasicColor), do: BasicColor
  def jparam_type(:jm_setGameInfo), do: GameInfo
  def jparam_type(:jm_setLayerProcessorList), do: BasicArrayList
  def jparam_type(:jm_setPlayerGameInputCompositeInterface), do: PlayerGameInputCompositeInterface
  def jparam_type(_), do: nil

def jstatic_NULL_ALLBINARY_LAYER_MANAGER(), do: JR.static_get(__MODULE__, :NULL_ALLBINARY_LAYER_MANAGER, fn -> nil end)
  def jstatic_set_NULL_ALLBINARY_LAYER_MANAGER(value), do: JR.static_put(__MODULE__, :NULL_ALLBINARY_LAYER_MANAGER, value)
def jstatic_ID(), do: JR.static_get(__MODULE__, :ID, fn -> nil end)
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_ALLBINARY_LAYER_MANAGER, fn -> jstatic_set_NULL_ALLBINARY_LAYER_MANAGER(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ID, fn -> jstatic_set_ID(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [22])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :backgroundBasicColor, nil)
    JR.put(this, :foregroundBasicColor, nil)
    JR.put(this, :gameInfo, nil)
    JR.put(this, :playerGameInputCompositeInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.rput(this, :playerGameInputCompositeInterface, NullPlayerGameInputComposite.jstatic_NULL_PLAYER_GAME_INPUT_COMPOSITE())
    nil
  end


  def jm_getNullInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (AllBinaryGameLayerManager.jstatic_NULL_ALLBINARY_LAYER_MANAGER() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            AllBinaryGameLayerManager.jstatic_set_NULL_ALLBINARY_LAYER_MANAGER(AllBinaryGameLayerManager.jnew(JR.get(BasicColorFactory.jm_getInstance(), :BLACK), JR.get(BasicColorFactory.jm_getInstance(), :WHITE), GameInfo.jstatic_NONE()))
        end
        throw({:jreturn, AllBinaryGameLayerManager.jstatic_NULL_ALLBINARY_LAYER_MANAGER()})
    end)
  end


  def jnew(p_backgroundBasicColor, p_foregroundBasicColor, p_gameInfo) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_backgroundBasicColor, p_foregroundBasicColor, p_gameInfo)
    this
  end

  def jinit(this, p_backgroundBasicColor, p_foregroundBasicColor, p_gameInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      AllBinaryLayerManager.jinit(this)
      jinitfields(this)
        JR.rput(this, :backgroundBasicColor, p_backgroundBasicColor)
        JR.rput(this, :foregroundBasicColor, p_foregroundBasicColor)
        l_itemColorFactory = ItemColorFactory.jm_getInstance()
        JR.put(l_itemColorFactory, :INVERT_PAINT, JR.call(JR.get(this, :backgroundBasicColor), :jm_intValue, []))
        JR.put(l_itemColorFactory, :PAINT, JR.call(JR.get(this, :foregroundBasicColor), :jm_intValue, []))
        JR.rput(this, :gameInfo, p_gameInfo)
    end)
  end


  def jm_getLayerManager(this) do
    _ = this
    this
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getBackgroundBasicColor(this) do
    _ = this
    JR.get(this, :backgroundBasicColor)
  end


  def jm_setBackgroundBasicColor(this, p_backgroundBasicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :backgroundBasicColor, p_backgroundBasicColor)
        JR.put(ItemColorFactory.jm_getInstance(), :INVERT_PAINT, JR.call(JR.get(this, :backgroundBasicColor), :jm_intValue, []))
    end)
  end


  def jm_getForegroundBasicColor(this) do
    _ = this
    JR.get(this, :foregroundBasicColor)
  end


  def jm_setForegroundBasicColor(this, p_foregroundBasicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :foregroundBasicColor, p_foregroundBasicColor)
        JR.put(ItemColorFactory.jm_getInstance(), :PAINT, JR.call(JR.get(this, :foregroundBasicColor), :jm_intValue, []))
    end)
  end


  def jm_getGameInfo(this) do
    _ = this
    JR.get(this, :gameInfo)
  end


  def jm_setGameInfo(this, p_gameInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :gameInfo, p_gameInfo)
    end)
  end


  def jm_setLayerProcessorList(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layerProcessorInterfaceArray = JR.anew(JR.call(p_list, :jm_size, []), nil)
        l_size = JR.alength(l_layerProcessorInterfaceArray)
        (jloop_n71373 = fn jloop_n71373, l_index ->
          if (l_index < l_size) do
            JR.aset(l_layerProcessorInterfaceArray, l_index, JR.aget(JR.get(p_list, :objectArray), l_index))
            jloop_n71373.(jloop_n71373, JR.int32(l_index + 1))
          end
        end
        jloop_n71373.(jloop_n71373, 0))
        JR.call(this, :jm_setLayerProcessorArray, [l_layerProcessorInterfaceArray])
    end)
  end


  def jm_setPlayerGameInputCompositeInterface(this, p_playerGameInputCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :playerGameInputCompositeInterface, p_playerGameInputCompositeInterface)
    end)
  end


  def jm_getPlayerGameInputCompositeInterface(this) do
    _ = this
    JR.get(this, :playerGameInputCompositeInterface)
  end
end


