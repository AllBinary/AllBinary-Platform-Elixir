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
# package org.allbinary.graphics.j2me.workarea.canvas

defmodule Grid do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :grid, nil)
    JR.put(this, :isGridOn, false)
    JR.put(this, :isGridPossible, false)
    JR.put(this, :zoom, 0)
    JR.put(this, :isChanged, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :isGridOn, true)
        JR.put(this, :isGridPossible, false)
        JR.put(this, :zoom, 3)
        JR.put(this, :isChanged, true)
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


  def jnew(p_grid) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_grid)
    this
  end

  def jinit(this, p_grid) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :grid, JR.get(p_grid, :grid))
        JR.call(this, :jm_showGrid, [JR.get(p_grid, :isGridOn)])
        JR.put(this, :isGridPossible, JR.get(p_grid, :isGridPossible))
        JR.call(this, :jm_setZoom, [JR.call(p_grid, :jm_getZoom, [])])
    end)
  end


  def jm_isGridOn(this) do
    _ = this
    JR.get(this, :isGridOn)
  end


  def jm_isGridPossible(this) do
    _ = this
    JR.get(this, :isGridPossible)
  end


  def jm_getGrid(this) do
    _ = this
    JR.get(this, :grid)
  end


  def jm_getZoom(this) do
    _ = this
    JR.get(this, :zoom)
  end


  def jm_showGrid(this, p_value) when is_boolean(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :isGridOn, p_value)
    end)
  end


  def jm_setZoom(this, p_zoom) when is_integer(p_zoom) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :zoom, p_zoom)
        JR.put(this, :zoom, JR.lget(f, :zoom))
        if (JR.get(this, :zoom) < 1) do
            JR.lset(f, :zoom, 1)
        end
        JR.put(this, :isChanged, true)
    end)
  end
end


