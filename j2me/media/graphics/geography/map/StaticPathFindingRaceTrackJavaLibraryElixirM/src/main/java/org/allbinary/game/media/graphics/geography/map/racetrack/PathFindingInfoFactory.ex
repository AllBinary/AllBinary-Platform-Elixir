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
# package org.allbinary.game.media.graphics.geography.map.racetrack

defmodule PathFindingInfoFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BasePathFindingInfoFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> PathFindingInfoFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, PathFindingInfoFactory.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasePathFindingInfoFactory.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstancePathFindingInfo(this, p_geographicMapInterface, p_graphArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :graphArray, p_graphArray)
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        PreLogUtil.jm_put(JR.get(JR.lget(f, :commonStrings), :START), this, JR.get(JR.lget(f, :commonStrings), :GET_INSTANCE))
        JR.lset(f, :pathFindingInfo, PathFindingInfo.jnew(PathFindingNodeCostInfoFactoryBase.jnew(), BasicArrayListS.jnew(1), BasicArrayListS.jnew(1)))
        JR.call(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance(), :jm_init, [])
        JR.call(this, :jm_init, [JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :graphArray)])
        throw({:jreturn, JR.lget(f, :pathFindingInfo)})
    end)
  end
end


