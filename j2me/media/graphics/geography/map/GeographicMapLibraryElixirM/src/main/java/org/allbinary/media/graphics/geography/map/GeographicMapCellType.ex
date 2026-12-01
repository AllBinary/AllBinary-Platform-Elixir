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

defmodule GeographicMapCellType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(), do: JR.static_get(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY, fn -> JR.anew(0, nil) end)
  def jstatic_set_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(value), do: JR.static_put(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY, value)
def jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE(), do: JR.static_get(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_TYPE, fn -> GeographicMapCellType.jnew(J.Integer.jstatic_MIN_VALUE(), 0) end)
  def jstatic_set_NULL_GEOGRAPHIC_MAP_CELL_TYPE(value), do: JR.static_put(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_TYPE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :type, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_type, p_reset) when is_integer(p_type) and is_integer(p_reset) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_type, p_reset)
    this
  end

  def jinit(this, p_type, p_reset) when is_integer(p_type) and is_integer(p_reset) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :type, p_type)
      JR.lset(f, :reset, p_reset)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :type, JR.lget(f, :type))
        if (JR.lget(f, :type) != J.Integer.jstatic_MIN_VALUE()) do
            JR.lset(f, :geographicMapCellTypeFactory, GeographicMapCellTypeFactory.jm_getInstance())
            JR.lset(f, :geographicMapCellTypeArray, JR.call(JR.lget(f, :geographicMapCellTypeFactory), :jm_getGeographicMapCellTypeArray, []))
            if ((JR.aget(JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :type)) == nil) || (JR.lget(f, :reset) == 1)) do
                JR.aset(JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :type), this)
            else
                if (JR.lget(f, :reset) != -1) do
                    throw({:jexception, JR.exception("RuntimeException", "")})
                end
            end
        end
    end)
  end


  def jm_getType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :type)})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [JR.get(this, :type)]), :jm_toString, [])})
    end)
  end
end


