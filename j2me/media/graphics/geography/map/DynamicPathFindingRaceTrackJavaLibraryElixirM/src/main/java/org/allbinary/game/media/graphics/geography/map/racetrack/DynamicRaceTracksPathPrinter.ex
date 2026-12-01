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

defmodule DynamicRaceTracksPathPrinter do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RaceTracksPathPrinter
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end

  def jinit(this) do
    RaceTracksPathPrinter.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_printAllPaths(this, p_raceTrackGeographicMapInterfaceFactoryInterface, p_pathFindingInfo, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackGeographicMapInterfaceFactoryInterface, p_raceTrackGeographicMapInterfaceFactoryInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :size, p_size)
        try do
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :geographicMapInterface, JR.call(JR.lget(f, :raceTrackGeographicMapInterfaceFactoryInterface), :jm_getTrackInstance, [JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [JR.lget(f, :index)])]))
                JR.lset(f, :list, JR.call(PathGenerator.jm_getInstance(), :jm_createList, [JR.lget(f, :geographicMapInterface), RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance(), JR.lget(f, :pathFindingInfo), 10]))
                IO.puts(JR.str("Track " <> JR.str(JR.lget(f, :index))))
                JR.call(this, :jm_printPaths, [JR.lget(f, :list)])
            end)
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :PROCESS), JR.lget(f, :e)])
        end
    end)
  end

  def jm_printAllPaths(this, a1, a2, a3), do: JR.scall(RaceTracksPathPrinter, :jm_printAllPaths, [this, a1, a2, a3])
end


