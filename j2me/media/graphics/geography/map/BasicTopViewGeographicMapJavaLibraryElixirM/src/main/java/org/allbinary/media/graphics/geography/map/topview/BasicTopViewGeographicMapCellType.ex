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
# package org.allbinary.media.graphics.geography.map.topview

defmodule BasicTopViewGeographicMapCellType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_createType, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isType), do: GeographicMapCellType
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :cost, 0)
    JR.put(this, :types, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jm_createType(p_name, p_type, p_cost) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_type) and is_integer(p_cost) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :name, p_name)
      JR.lset(f, :type, p_type)
      JR.lset(f, :cost, p_cost)
        JR.lset(f, :types, BasicArrayListS.jnew(1))
        JR.call(JR.lget(f, :types), :jm_add, [JR.lget(f, :type)])
        throw({:jreturn, BasicTopViewGeographicMapCellType.jnew(JR.lget(f, :name), JR.lget(f, :types), JR.lget(f, :cost))})
    end)
  end


  def jnew(p_name, p_types, p_cost) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_cost) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_types, p_cost)
    this
  end

  def jinit(this, p_name, p_types, p_cost) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_cost) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :name, p_name)
      JR.lset(f, :types, p_types)
      JR.lset(f, :cost, p_cost)
      JObject.jinit(this)
      jinitfields(this)
        JR.lset(f, :size, JR.call(JR.lget(f, :types), :jm_size, []))
        JR.lset(f, :typeArray, JR.anew(JR.lget(f, :size), 0, "I"))
        JR.lset(f, :typeAsInteger, nil)
        JR.lset(f, :type, 0)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :typeAsInteger, (JR.call(JR.lget(f, :types), :jm_get, [JR.lget(f, :index)])))
            JR.lset(f, :type, JR.call(JR.lget(f, :typeAsInteger), :jm_intValue, []))
            if (JR.aget(JR.call(GeographicMapCellTypeFactory.jm_getInstance(), :jm_getGeographicMapCellTypeArray, []), JR.lget(f, :type)) == nil) do
                RaceTrackGeographicMapCellType.jnew(JR.lget(f, :name), JR.lget(f, :type), JR.lget(f, :cost), 0)
            else
                nil
            end
            JR.aset(JR.lget(f, :typeArray), JR.lget(f, :index), JR.lget(f, :type))
        end)
        JR.put(this, :name, JR.lget(f, :name))
        JR.put(this, :cost, JR.lget(f, :cost))
        JR.put(this, :types, JR.lget(f, :typeArray))
    end)
  end


  def jm_isType(this, p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :type, p_type)
        throw({:jreturn, JR.call(this, :jm_hasType, [JR.call(JR.lget(f, :type), :jm_getType, [])])})
    end)
  end


  def jm_hasType(this, p_type) when is_integer(p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :type, p_type)
        JR.lset(f, :size, JR.alength(JR.get(this, :types)))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            if (JR.aget(JR.get(this, :types), JR.lget(f, :index)) == JR.lget(f, :type)) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_getTypes(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :types)})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringMaker, StringMaker.jnew())
        JR.lset(f, :size, JR.alength(JR.get(this, :types)))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.call(JR.call(JR.lget(f, :stringMaker), :jm_appendint, [JR.aget(JR.get(this, :types), JR.lget(f, :index))]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA)])
        end)
        throw({:jreturn, JR.call(JR.lget(f, :stringMaker), :jm_toString, [])})
    end)
  end
end


