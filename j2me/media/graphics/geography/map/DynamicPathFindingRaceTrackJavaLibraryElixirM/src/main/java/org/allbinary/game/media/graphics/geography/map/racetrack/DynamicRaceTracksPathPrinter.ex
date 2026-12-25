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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
        try do
            (jloop_n70638 = fn jloop_n70638, l_index ->
              if (l_index < p_size) do
                l_geographicMapInterface = JR.call(p_raceTrackGeographicMapInterfaceFactoryInterface, :jm_getTrackInstance, [JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [l_index])])
                l_list = JR.call(PathGenerator.jm_getInstance(), :jm_createList, [l_geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance(), p_pathFindingInfo, 10])
                IO.puts(JR.str("Track " <> JR.str(l_index)))
                JR.call(this, :jm_printPaths, [l_list])
                jloop_n70638.(jloop_n70638, JR.int32(l_index + 1))
              end
            end
            jloop_n70638.(jloop_n70638, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :PROCESS), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_printAllPaths(this, a1, a2, a3), do: JR.scall(RaceTracksPathPrinter, :jm_printAllPaths, [this, a1, a2, a3])
end


