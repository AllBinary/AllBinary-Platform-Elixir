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
# package org.allbinary.graphics.color

defmodule SmallBasicColorCacheFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: BasicColor
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SmallBasicColorCacheFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :SIZE, 0)
    JR.put(this, :INDEX_TO_COLOR, nil)
    JR.put(this, :BASIC_COLOR_ARRAY, nil)
    JR.put(this, :colorIndex, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :SIZE, 255)
        JR.rput(this, :INDEX_TO_COLOR, JR.anew(JR.get(this, :SIZE), 0, "I"))
        JR.rput(this, :BASIC_COLOR_ARRAY, JR.anew(JR.get(this, :SIZE), nil))
        JR.put(this, :colorIndex, 0)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SmallBasicColorCacheFactory.jstatic_instance()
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


  def jm_add(this, p_basicDefaultColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :BASIC_COLOR_ARRAY), JR.get(this, :colorIndex), p_basicDefaultColor)
        JR.aset(JR.get(this, :INDEX_TO_COLOR), JR.get(this, :colorIndex), JR.call(p_basicDefaultColor, :jm_intValue, []))
        JR.postinc(this, :colorIndex, 1, :int32)
    end)
  end


  def jm_getAndOrCreate(this, p_colorAsInt) when is_integer(p_colorAsInt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :basicColor, nil)
        (jloop_n66919 = fn jloop_n66919, l_index ->
          if (l_index < JR.get(this, :SIZE)) do
            if (JR.aget(JR.get(this, :INDEX_TO_COLOR), l_index) == p_colorAsInt) do
                throw({:jreturn, JR.aget(JR.get(this, :BASIC_COLOR_ARRAY), l_index)})
            end
            jloop_n66919.(jloop_n66919, JR.int32(l_index + 1))
          end
        end
        jloop_n66919.(jloop_n66919, 0))
        l_ALPHA_MASK = JR.int32(0xFF000000)
        JR.lset(f, :basicColor, JR.call(BasicColorFactory.jm_getInstance(), :jm_createInstanceAN, [Bitwise.band(p_colorAsInt, l_ALPHA_MASK), Bitwise.band(p_colorAsInt, JR.int32(0x00FFFFFF)), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]))
        JR.call(this, :jm_add, [JR.lget(f, :basicColor)])
        throw({:jreturn, JR.lget(f, :basicColor)})
    end)
  end
end


