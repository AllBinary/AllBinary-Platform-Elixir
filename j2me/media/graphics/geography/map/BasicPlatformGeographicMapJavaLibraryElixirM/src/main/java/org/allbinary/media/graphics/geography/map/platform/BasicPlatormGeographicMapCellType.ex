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

  def jrc(), do: 1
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
      _ = nil
        l_types = BasicArrayListS.jnew(1)
        JR.call(l_types, :jm_add, [JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [p_type])])
        l_basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType.jnew(l_types)
        throw({:jreturn, l_basicPlatormGeographicMapCellType})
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
      JObject.jinit(this)
      jinitfields(this)
        l_size = JR.call(p_types, :jm_size, [])
        l_typeArray = JR.anew(l_size, 0, "I")
        JR.lset(f, :typeAsInteger, nil)
        JR.lset(f, :type, 0)
        (jloop_n67218 = fn jloop_n67218, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :typeAsInteger, (JR.call(p_types, :jm_get, [l_index])))
            JR.lset(f, :type, JR.call(JR.lget(f, :typeAsInteger), :jm_intValue, []))
            GeographicMapCellType.jnew(JR.lget(f, :type), 0)
            JR.aset(l_typeArray, l_index, JR.lget(f, :type))
            jloop_n67218.(jloop_n67218, JR.int32(l_index + 1))
          end
        end
        jloop_n67218.(jloop_n67218, 0))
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
        (jloop_n67667 = fn jloop_n67667, l_index ->
          if (l_index < l_size) do
            if (JR.aget(JR.get(this, :types), l_index) == p_type) do
                throw({:jreturn, true})
            end
            jloop_n67667.(jloop_n67667, JR.int32(l_index + 1))
          end
        end
        jloop_n67667.(jloop_n67667, 0))
        throw({:jreturn, false})
    end)
  end
end


