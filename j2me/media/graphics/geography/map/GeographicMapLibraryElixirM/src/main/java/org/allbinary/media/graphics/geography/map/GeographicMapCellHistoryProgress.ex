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
# package org.allbinary.media.graphics.geography.map

defmodule GeographicMapCellHistoryProgress do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GeographicMapCellHistoryProgressBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :totalVisitedArray, nil)
    JR.put(this, :geographicMapCellHistoryArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :totalVisitedArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY))
        JR.put(this, :geographicMapCellHistoryArray, GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY())
    nil
  end


  def jnew(p_geographicMapCellHistoryArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_geographicMapCellHistoryArray)
    this
  end

  def jinit(this, p_geographicMapCellHistoryArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellHistoryArray, p_geographicMapCellHistoryArray)
      GeographicMapCellHistoryProgressBase.jinit(this)
      jinitfields(this)
        JR.put(this, :geographicMapCellHistoryArray, JR.lget(f, :geographicMapCellHistoryArray))
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :totalVisitedArray, JR.anew(JR.alength(JR.get(this, :geographicMapCellHistoryArray)), 0, "I"))
    end)
  end


  def jm_isAnyProgress(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :isProgressing, false)
        JR.lset(f, :size, JR.alength(JR.get(this, :geographicMapCellHistoryArray)))
        JR.lset(f, :currentTotalVisited, 0)
        JR.lset(f, :totalVisited, 0)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :totalVisited, JR.call(JR.aget(JR.get(this, :geographicMapCellHistoryArray), JR.lget(f, :index)), :jm_getTotalVisited, []))
            JR.lset(f, :currentTotalVisited, JR.aget(JR.get(this, :totalVisitedArray), JR.lget(f, :index)))
            if (JR.lget(f, :currentTotalVisited) < JR.lget(f, :totalVisited)) do
                JR.lset(f, :isProgressing, true)
                JR.aset(JR.get(this, :totalVisitedArray), JR.lget(f, :index), JR.lget(f, :totalVisited))
            end
        end)
        throw({:jreturn, JR.lget(f, :isProgressing)})
    end)
  end
end


