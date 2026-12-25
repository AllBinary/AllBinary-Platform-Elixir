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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jm_createType(p_name, p_type, p_cost) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_type) and is_integer(p_cost) do
    JR.method(fn ->
      _ = nil
        l_types = BasicArrayListS.jnew(1)
        JR.call(l_types, :jm_add, [p_type])
        throw({:jreturn, BasicTopViewGeographicMapCellType.jnew(p_name, l_types, p_cost)})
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
      JObject.jinit(this)
      jinitfields(this)
        l_size = JR.call(p_types, :jm_size, [])
        l_typeArray = JR.anew(l_size, 0, "I")
        JR.lset(f, :typeAsInteger, nil)
        JR.lset(f, :type, 0)
        (jloop_n68341 = fn jloop_n68341, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :typeAsInteger, (JR.call(p_types, :jm_get, [l_index])))
            JR.lset(f, :type, JR.call(JR.lget(f, :typeAsInteger), :jm_intValue, []))
            if (JR.aget(JR.call(GeographicMapCellTypeFactory.jm_getInstance(), :jm_getGeographicMapCellTypeArray, []), JR.lget(f, :type)) == nil) do
                RaceTrackGeographicMapCellType.jnew(p_name, JR.lget(f, :type), p_cost, 0)
            else
                nil
            end
            JR.aset(l_typeArray, l_index, JR.lget(f, :type))
            jloop_n68341.(jloop_n68341, JR.int32(l_index + 1))
          end
        end
        jloop_n68341.(jloop_n68341, 0))
        JR.rput(this, :name, p_name)
        JR.put(this, :cost, p_cost)
        JR.rput(this, :types, l_typeArray)
    end)
  end


  def jm_isType(this, p_type) do
    _ = this
    JR.call(this, :jm_hasType, [JR.call(p_type, :jm_getType, [])])
  end


  def jm_hasType(this, p_type) when is_integer(p_type) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :types))
        (jloop_n68967 = fn jloop_n68967, l_index ->
          if (l_index < l_size) do
            if (JR.aget(JR.get(this, :types), l_index) == p_type) do
                throw({:jreturn, true})
            end
            jloop_n68967.(jloop_n68967, JR.int32(l_index + 1))
          end
        end
        jloop_n68967.(jloop_n68967, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_getTypes(this) do
    _ = this
    JR.get(this, :types)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringMaker = StringMaker.jnew()
        l_size = JR.alength(JR.get(this, :types))
        (jloop_n69294 = fn jloop_n69294, l_index ->
          if (l_index < l_size) do
            JR.call(JR.call(l_stringMaker, :jm_appendint, [JR.aget(JR.get(this, :types), l_index)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA)])
            jloop_n69294.(jloop_n69294, JR.int32(l_index + 1))
          end
        end
        jloop_n69294.(jloop_n69294, 0))
        throw({:jreturn, JR.call(l_stringMaker, :jm_toString, [])})
    end)
  end
end


