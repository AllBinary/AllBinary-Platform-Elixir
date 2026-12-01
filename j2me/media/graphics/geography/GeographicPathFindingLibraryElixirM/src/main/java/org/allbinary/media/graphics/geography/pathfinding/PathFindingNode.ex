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
# package org.allbinary.media.graphics.geography.pathfinding

defmodule PathFindingNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGeographicMapCellPositionP), do: GeographicMapCellPosition
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :parent, nil)
    JR.put(this, :geographicMapCellPosition, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :parent, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        JR.put(this, :geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
    nil
  end


  def jnew(p_parent, p_geographicMapCellPosition) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parent, p_geographicMapCellPosition)
    this
  end

  def jinit(this, p_parent, p_geographicMapCellPosition) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :parent, p_parent)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :parent, JR.lget(f, :parent))
        JR.call(this, :jm_setGeographicMapCellPositionP, [JR.lget(f, :geographicMapCellPosition)])
        if (JR.get(this, :geographicMapCellPosition) == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jexception, JR.exception("Exception", "No GeographicMapCellPosition")})
        end
    end)
  end


  def jm_getParentP(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :parent)})
    end)
  end


  def jm_setGeographicMapCellPositionP(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.put(this, :geographicMapCellPosition, JR.lget(f, :geographicMapCellPosition))
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.class_name(this)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :COLON_SEP)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Path: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :geographicMapCellPosition), :jm_toString, [])])
        JR.lset(f, :pathFindingNode, JR.call(this, :jm_getParentP, []))
        JR.jwhile(fn -> (JR.lget(f, :pathFindingNode) != nil) end, fn ->
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(JR.lget(f, :pathFindingNode), :geographicMapCellPosition), :jm_toString, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
            JR.lset(f, :pathFindingNode, JR.call(JR.lget(f, :pathFindingNode), :jm_getParentP, []))
        end)
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end
end


