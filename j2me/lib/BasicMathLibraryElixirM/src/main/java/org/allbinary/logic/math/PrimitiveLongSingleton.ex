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

defmodule PrimitiveLongSingleton do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PrimitiveLongSingleton.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :UNK, nil)
    JR.put(this, :NUMBER_ARRAY, nil)
    JR.put(this, :NUMBER_CHAR_ARRAY, nil)
    JR.put(this, :NUMBER_CHAR_ARRAYS, nil)
    JR.put(this, :ZERO, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :UNK, JR.afrom([?U, ?n, ?k]))
        JR.rput(this, :NUMBER_ARRAY, JR.afrom([0, 1, 2, 3, 4, 5, 6, 7, 8, 9]))
        JR.rput(this, :NUMBER_CHAR_ARRAY, JR.afrom([?0, ?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9]))
        JR.rput(this, :NUMBER_CHAR_ARRAYS, JR.afrom([JR.afrom([?0]), JR.afrom([?1]), JR.afrom([?2]), JR.afrom([?3]), JR.afrom([?4]), JR.afrom([?5]), JR.afrom([?6]), JR.afrom([?7]), JR.afrom([?8]), JR.afrom([?9])]))
        JR.rput(this, :ZERO, JR.afrom([JR.aget(JR.get(this, :NUMBER_CHAR_ARRAY), 0)]))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    PrimitiveLongSingleton.jstatic_instance()
  end


  def jm_getNumberFromChar(this, p_numberAsChar) when is_integer(p_numberAsChar) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :NUMBER_CHAR_ARRAY))
        (jloop_n66723 = fn jloop_n66723, l_index ->
          if (l_index < l_size) do
            if (JR.aget(JR.get(this, :NUMBER_CHAR_ARRAY), l_index) == p_numberAsChar) do
                throw({:jreturn, JR.aget(JR.get(this, :NUMBER_ARRAY), l_index)})
            end
            jloop_n66723.(jloop_n66723, JR.int32(l_index + 1))
          end
        end
        jloop_n66723.(jloop_n66723, 0))
        throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["numberAsChar was not in array: "]), :jm_appendchar, [p_numberAsChar]), :jm_toString, []))})
    end)
  end
end


