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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(), do: JR.static_get(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY, fn -> nil end)
  def jstatic_set_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(value), do: JR.static_put(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY, value)
def jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE(), do: JR.static_get(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_TYPE, fn -> nil end)
  def jstatic_set_NULL_GEOGRAPHIC_MAP_CELL_TYPE(value), do: JR.static_put(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_TYPE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY, fn -> jstatic_set_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(JR.anew(0, nil)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_TYPE, fn -> jstatic_set_NULL_GEOGRAPHIC_MAP_CELL_TYPE(GeographicMapCellType.jnew(J.Integer.jstatic_MIN_VALUE(), 0)) end)
    end)
    nil
  end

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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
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
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :type, p_type)
        if (p_type != J.Integer.jstatic_MIN_VALUE()) do
            l_geographicMapCellTypeFactory = GeographicMapCellTypeFactory.jm_getInstance()
            l_geographicMapCellTypeArray = JR.call(l_geographicMapCellTypeFactory, :jm_getGeographicMapCellTypeArray, [])
            if ((JR.aget(l_geographicMapCellTypeArray, p_type) == nil) || (p_reset == 1)) do
                JR.aset(l_geographicMapCellTypeArray, p_type, this)
            else
                if (p_reset != -1) do
                    throw({:jexception, JR.exception("RuntimeException", "")})
                end
            end
        end
    end)
  end


  def jm_getType(this) do
    _ = this
    JR.get(this, :type)
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [JR.get(this, :type)]), :jm_toString, [])
  end
end


