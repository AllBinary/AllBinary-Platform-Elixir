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
# package org.allbinary.logic.math

defmodule SmallLongFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SmallLongFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NEGATIVE_MAX, 0)
    JR.put(this, :POSITIVE_MAX, 0)
    JR.put(this, :INTEGER_ARRAY, nil)
    JR.put(this, :STRING_ARRAY, nil)
    JR.put(this, :MIN, 0)
    JR.put(this, :lastMin, 0)
    JR.put(this, :lastNegativeMin, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :NEGATIVE_MAX, 500)
        JR.put(this, :POSITIVE_MAX, JR.int32(0x2D1))
        JR.rput(this, :INTEGER_ARRAY, JR.anew(JR.int32(JR.get(this, :NEGATIVE_MAX) + JR.get(this, :POSITIVE_MAX)), nil))
        JR.rput(this, :STRING_ARRAY, JR.anew(JR.int32(JR.get(this, :NEGATIVE_MAX) + JR.get(this, :POSITIVE_MAX)), nil))
        JR.put(this, :MIN, 0)
        JR.put(this, :lastMin, 0)
        JR.put(this, :lastNegativeMin, 0)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SmallLongFactory.jstatic_instance()
  end


  def jm_initWithRange(this, p_value, p_negativeValue) when is_integer(p_value) and is_integer(p_negativeValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n66457 = fn jloop_n66457, l_index ->
          if (l_index >= JR.get(this, :lastMin)) do
            JR.aset(JR.get(this, :INTEGER_ARRAY), JR.int32(l_index + JR.get(this, :NEGATIVE_MAX)), l_index)
            jloop_n66457.(jloop_n66457, JR.int32(l_index - 1))
          end
        end
        jloop_n66457.(jloop_n66457, JR.int32(p_value - 1)))
        (jloop_n66618 = fn jloop_n66618, l_index ->
          if (l_index >= JR.get(this, :lastNegativeMin)) do
            JR.aset(JR.get(this, :INTEGER_ARRAY), l_index, JR.int32(-l_index))
            jloop_n66618.(jloop_n66618, JR.int32(l_index - 1))
          end
        end
        jloop_n66618.(jloop_n66618, JR.int32(p_negativeValue - 1)))
        if (JR.get(this, :lastMin) < p_value) do
            JR.put(this, :lastMin, p_value)
            JR.put(this, :MIN, p_value)
        end
        if (JR.get(this, :lastNegativeMin) < p_negativeValue) do
            JR.put(this, :lastNegativeMin, p_negativeValue)
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.aget(JR.get(this, :INTEGER_ARRAY), 0) == nil) do
            if ((JR.get(this, :lastMin) < JR.get(this, :POSITIVE_MAX)) || (JR.get(this, :lastNegativeMin) < JR.get(this, :NEGATIVE_MAX))) do
                (jloop_n67078 = fn jloop_n67078, l_index ->
                  if (l_index >= JR.get(this, :lastMin)) do
                    JR.aset(JR.get(this, :INTEGER_ARRAY), JR.int32(l_index + JR.get(this, :NEGATIVE_MAX)), l_index)
                    jloop_n67078.(jloop_n67078, JR.int32(l_index - 1))
                  end
                end
                jloop_n67078.(jloop_n67078, JR.int32(JR.get(this, :POSITIVE_MAX) - 1)))
                (jloop_n67242 = fn jloop_n67242, l_index ->
                  if (l_index >= JR.get(this, :lastNegativeMin)) do
                    JR.aset(JR.get(this, :INTEGER_ARRAY), l_index, JR.int32(-l_index))
                    jloop_n67242.(jloop_n67242, JR.int32(l_index - 1))
                  end
                end
                jloop_n67242.(jloop_n67242, JR.int32(JR.get(this, :NEGATIVE_MAX) - 1)))
                JR.put(this, :lastMin, JR.get(this, :POSITIVE_MAX))
                JR.put(this, :lastNegativeMin, JR.get(this, :NEGATIVE_MAX))
            end
        end
    end)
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


  def jm_getInstanceNoThrow(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.int64(p_index + JR.get(this, :NEGATIVE_MAX)) > JR.int32(JR.alength(JR.get(this, :INTEGER_ARRAY)) - 1)) do
            throw({:jreturn, JR.aget(JR.get(this, :INTEGER_ARRAY), JR.int32(-1 + JR.get(this, :NEGATIVE_MAX)))})
        end
        throw({:jreturn, JR.aget(JR.get(this, :INTEGER_ARRAY), JR.int32((JR.int32(p_index)) + JR.get(this, :NEGATIVE_MAX)))})
    end)
  end


  def jm_getString(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_i = JR.int32(p_index + JR.get(this, :NEGATIVE_MAX))
        if (JR.aget(JR.get(this, :STRING_ARRAY), l_i) == nil) do
            JR.aset(JR.get(this, :STRING_ARRAY), l_i, JR.call(JR.aget(JR.get(this, :INTEGER_ARRAY), l_i), :jm_toString, []))
        end
        throw({:jreturn, JR.aget(JR.get(this, :STRING_ARRAY), l_i)})
    end)
  end
end


