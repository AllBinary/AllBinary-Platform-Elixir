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
# package org.allbinary.media.graphics.geography.map.racetrack

defmodule RaceTrackRoadsGeographicMapCellHistoryFactory do
  def jsuper(), do: JObject
def jstatic_geographicMapCellHistory(), do: JR.static_get(__MODULE__, :geographicMapCellHistory, fn -> GeographicMapCellHistory.jnew() end)
  def jstatic_set_geographicMapCellHistory(value), do: JR.static_put(__MODULE__, :geographicMapCellHistory, value)

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory()})
    end)
  end
end


