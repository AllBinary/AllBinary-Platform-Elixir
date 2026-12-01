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
# package org.allbinary.media.graphics.geography.map.platform

defmodule BasicPlatormGeographicMapCellType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_createType, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isType), do: GeographicMapCellType
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :types, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_createType(p_type) when is_integer(p_type) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :type, p_type)
        JR.lset(f, :types, BasicArrayListS.jnew(1))
        JR.call(JR.lget(f, :types), :jm_add, [JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [JR.lget(f, :type)])])
        JR.lset(f, :basicPlatormGeographicMapCellType, BasicPlatormGeographicMapCellType.jnew(JR.lget(f, :types)))
        throw({:jreturn, JR.lget(f, :basicPlatormGeographicMapCellType)})
    end)
  end


  def jnew(p_types) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_types)
    this
  end

  def jinit(this, p_types) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :types, p_types)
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
            GeographicMapCellType.jnew(JR.lget(f, :type), 0)
            JR.aset(JR.lget(f, :typeArray), JR.lget(f, :index), JR.lget(f, :type))
        end)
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
end


