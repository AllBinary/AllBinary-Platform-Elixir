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
# package org.allbinary.graphics

defmodule GPointCircularPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseCircularPool
  def jstatic_method?(_, _), do: false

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


  def jnew(p_size) when is_integer(p_size) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_size)
    this
  end

  def jinit(this, p_size) when is_integer(p_size) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BaseCircularPool.jinit(this)
      jinitfields(this)
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(p_size))
        JR.rput(this, :OBJECT_ARRAY, JR.anew(p_size, nil))
        (jloop_n66472 = fn jloop_n66472, l_index ->
          if (l_index >= 0) do
            JR.aset(JR.get(this, :OBJECT_ARRAY), l_index, CustomGPoint.jm_getInstance3(0, 0))
            jloop_n66472.(jloop_n66472, JR.int32(l_index - 1))
          end
        end
        jloop_n66472.(jloop_n66472, JR.int32(p_size - 1)))
    end)
  end
end


