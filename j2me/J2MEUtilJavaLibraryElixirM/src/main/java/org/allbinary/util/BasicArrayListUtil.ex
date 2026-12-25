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
# package org.allbinary.util

defmodule BasicArrayListUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getRandom), do: BasicArrayList
  def jparam_type(:jm_getRandomIndex), do: BasicArrayList
  def jparam_type(:jm_reverse), do: BasicArrayList
  def jparam_type(:jm_log), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicArrayListUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NULL_ARRAY_OF_ARRAY, nil)
    JR.put(this, :myRandomFactory, nil)
    JR.put(this, :immutableInstance, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NULL_ARRAY_OF_ARRAY, JR.anew_of(0, fn -> JR.anew(0, nil) end))
        JR.rput(this, :myRandomFactory, MyRandomFactory.jm_getInstance())
        JR.rput(this, :immutableInstance, ImmutableBasicArrayList.jnew("Immutable", 0))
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
    BasicArrayListUtil.jstatic_instance()
  end


  def jm_getRandom(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_i_random = JR.call(this, :jm_getRandomIndex, [p_list])
        throw({:jreturn, JR.aget(JR.get(p_list, :objectArray), l_i_random)})
    end)
  end


  def jm_getRandomIndex(this, p_list) do
    _ = this
    JR.call(JR.get(this, :myRandomFactory), :jm_getAbsoluteNextInt, [JR.call(p_list, :jm_size, [])])
  end


  def jm_reverse(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_lastMinusOneIndex = JR.int32(JR.call(p_list, :jm_size, []) - 2)
        JR.lset(f, :temp, nil)
        l_size = div(l_lastMinusOneIndex, 2)
        JR.lset(f, :secondSwapIndex, 0)
        (jloop_n68193 = fn jloop_n68193, l_index ->
          if (l_index <= l_size) do
            JR.lset(f, :secondSwapIndex, JR.int32(l_lastMinusOneIndex - l_index))
            JR.lset(f, :temp, JR.call(p_list, :jm_removeAt, [l_index]))
            JR.call(p_list, :jm_addAt, [l_index, JR.call(p_list, :jm_removeAt, [JR.lget(f, :secondSwapIndex)])])
            JR.call(p_list, :jm_addAt, [JR.int32(JR.lget(f, :secondSwapIndex) + 1), JR.lget(f, :temp)])
            jloop_n68193.(jloop_n68193, JR.int32(l_index + 1))
          end
        end
        jloop_n68193.(jloop_n68193, 0))
    end)
  end


  def jm_log(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_S_LABEL = " s: "
        l_size = JR.call(p_list, :jm_size, [])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :TOTAL_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [l_size])
        (jloop_n68719 = fn jloop_n68719, l_index ->
          if (l_index >= 0) do
            l_usedList = JR.aget(JR.get(p_list, :objectArray), l_index)
            JR.call(l_stringBuffer, :jm_append, [l_S_LABEL])
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(l_usedList, :jm_size, [])])
            jloop_n68719.(jloop_n68719, JR.int32(l_index - 1))
          end
        end
        jloop_n68719.(jloop_n68719, JR.int32(l_size - 1)))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getImmutableInstance(this) do
    _ = this
    JR.get(this, :immutableInstance)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_commonPhoneStrings = CommonPhoneStrings.jm_getInstance()
        l_list = BasicArrayListD.jnew()
        JR.call(l_list, :jm_add, [JR.get(l_commonPhoneStrings, :ONE)])
        JR.call(l_list, :jm_add, [JR.get(l_commonPhoneStrings, :TWO)])
        JR.call(l_list, :jm_add, [JR.get(l_commonPhoneStrings, :THREE)])
        JR.call(l_list, :jm_add, [JR.get(l_commonPhoneStrings, :FOUR)])
        JR.call(l_list, :jm_add, [JR.get(l_commonPhoneStrings, :FIVE)])
        JR.call(l_list, :jm_add, [JR.get(l_commonPhoneStrings, :SIX)])
        JR.call(l_list, :jm_add, [JR.get(l_commonPhoneStrings, :SEVEN)])
        JR.call(l_list, :jm_add, [JR.get(l_commonPhoneStrings, :EIGHT)])
        JR.call(l_list, :jm_add, [JR.get(l_commonPhoneStrings, :NINE)])
        JR.call(BasicArrayListUtil.jm_getInstance(), :jm_reverse, [l_list])
        IO.puts(JR.str(JR.call(l_list, :jm_toString, [])))
    end)
  end
end


