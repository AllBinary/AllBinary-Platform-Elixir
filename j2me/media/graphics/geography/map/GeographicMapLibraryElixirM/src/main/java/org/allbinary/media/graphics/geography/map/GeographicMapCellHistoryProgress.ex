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

  def jrc(), do: 1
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
        JR.rput(this, :totalVisitedArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY))
        JR.rput(this, :geographicMapCellHistoryArray, GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY())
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
      GeographicMapCellHistoryProgressBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :geographicMapCellHistoryArray, p_geographicMapCellHistoryArray)
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :totalVisitedArray, JR.anew(JR.alength(JR.get(this, :geographicMapCellHistoryArray)), 0, "I"))
    end)
  end


  def jm_isAnyProgress(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :isProgressing, false)
        l_size = JR.alength(JR.get(this, :geographicMapCellHistoryArray))
        JR.lset(f, :currentTotalVisited, 0)
        JR.lset(f, :totalVisited, 0)
        (jloop_n67585 = fn jloop_n67585, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :totalVisited, JR.call(JR.aget(JR.get(this, :geographicMapCellHistoryArray), l_index), :jm_getTotalVisited, []))
            JR.lset(f, :currentTotalVisited, JR.aget(JR.get(this, :totalVisitedArray), l_index))
            if (JR.lget(f, :currentTotalVisited) < JR.lget(f, :totalVisited)) do
                JR.lset(f, :isProgressing, true)
                JR.aset(JR.get(this, :totalVisitedArray), l_index, JR.lget(f, :totalVisited))
            end
            jloop_n67585.(jloop_n67585, JR.int32(l_index + 1))
          end
        end
        jloop_n67585.(jloop_n67585, 0))
        throw({:jreturn, JR.lget(f, :isProgressing)})
    end)
  end
end


