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

defmodule AllBinaryTiledLayerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AllBinaryTiledLayerFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getMiniInstance), do: RaceTrackData
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_getInstance(this, p_raceTrackInfo, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :allbinaryTiledLayer, nil)
        l_tiledLayer = JR.call(TiledLayerFactory.jnew(), :jm_getInstance, [p_raceTrackData])
        JR.lset(f, :allbinaryTiledLayer, AllBinaryJ2METiledLayer.jnew(JR.call(p_raceTrackData, :jm_getId, []), l_tiledLayer, JR.call(p_raceTrackData, :jm_getMapArray, []), JR.call(JR.get(BasicColorFactory.jm_getInstance(), :RED), :jm_intValue, [])))
        JR.call(JR.lget(f, :allbinaryTiledLayer), :jm_setCells, [JR.call(p_raceTrackData, :jm_getMapArray, [])])
        throw({:jreturn, JR.lget(f, :allbinaryTiledLayer)})
    end)
  end


  def jm_getMiniInstance(this, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        l_tiledLayer = JR.call(TiledLayerFactory.jnew(), :jm_getMiniInstance, [p_raceTrackData])
        l_allbinaryTiledLayer = AllBinaryJ2METiledLayer.jnew(JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.int32(JR.int32(JR.call(JR.call(p_raceTrackData, :jm_getId, []), :jm_intValue, []) + 100) + 1)]), l_tiledLayer, JR.call(p_raceTrackData, :jm_getMapArray, []), JR.call(JR.get(BasicColorFactory.jm_getInstance(), :RED), :jm_intValue, []))
        JR.call(l_allbinaryTiledLayer, :jm_setCells, [JR.call(p_raceTrackData, :jm_getMapArray, [])])
        throw({:jreturn, l_allbinaryTiledLayer})
    end)
  end
end


