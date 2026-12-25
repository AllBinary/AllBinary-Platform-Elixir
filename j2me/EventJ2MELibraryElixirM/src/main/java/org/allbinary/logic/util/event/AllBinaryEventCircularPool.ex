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
# package org.allbinary.logic.util.event

defmodule AllBinaryEventCircularPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseCircularPool
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initAllBinaryEventCircularPool), do: AllBinaryEventObjectFactoryInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_max) when is_integer(p_max) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_max)
    this
  end

  def jinit(this, p_max) when is_integer(p_max) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BaseCircularPool.jinit(this)
      jinitfields(this)
        JR.rput(this, :OBJECT_ARRAY, JR.anew(p_max, nil))
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(p_max))
    end)
  end


  def jm_initAllBinaryEventCircularPool(this, p_allBinaryEventObjectFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :circularIndexUtil), :jm_setIndex, [0])
        l_size = JR.call(JR.get(this, :circularIndexUtil), :jm_getSize, [])
        (jloop_n66491 = fn jloop_n66491, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :OBJECT_ARRAY), l_index, JR.call(p_allBinaryEventObjectFactoryInterface, :jm_getInstance, []))
            jloop_n66491.(jloop_n66491, JR.int32(l_index + 1))
          end
        end
        jloop_n66491.(jloop_n66491, 0))
    end)
  end
end


