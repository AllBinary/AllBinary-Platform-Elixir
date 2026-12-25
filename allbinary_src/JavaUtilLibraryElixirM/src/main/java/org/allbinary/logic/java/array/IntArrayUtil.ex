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
# package org.allbinary.logic.java.array

defmodule IntArrayUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_toString, 1), do: true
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


  def jm_toString(p_array) do
    cond do
      JR.array_code(p_array) == "I" -> jm_toString___3I(p_array)
      true -> jm_toString___3_3_3I(p_array)
    end
  end

  # Java overload toString(ArrayType array) has the guards of an earlier clause: that clause picks it by the argument classes

  # Java overload toString(ArrayType array) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_toString___3I(p_array) do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        (jloop_n66103 = fn jloop_n66103, l_index ->
          if (l_index < JR.alength(p_array)) do
            JR.call(l_stringBuffer, :jm_appendint, [JR.aget(p_array, l_index)])
            if (l_index < JR.alength(p_array)) do
                JR.call(l_stringBuffer, :jm_append, [", "])
            end
            jloop_n66103.(jloop_n66103, JR.int32(l_index + 1))
          end
        end
        jloop_n66103.(jloop_n66103, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end

  def jm_toString___3_3I(p_array) do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        (jloop_n66409 = fn jloop_n66409, l_index ->
          if (l_index < JR.alength(p_array)) do
            JR.call(l_stringBuffer, :jm_append, ["{"])
            (jloop_n66444 = fn jloop_n66444, l_index2 ->
              if (l_index2 < JR.alength(JR.aget(p_array, l_index))) do
                JR.call(l_stringBuffer, :jm_appendint, [JR.int32(JR.aget(JR.aget(p_array, l_index), l_index2))])
                if (l_index2 < JR.int32(JR.alength(JR.aget(p_array, l_index)) - 1)) do
                    JR.call(l_stringBuffer, :jm_append, [", "])
                end
                jloop_n66444.(jloop_n66444, JR.int32(l_index2 + 1))
              end
            end
            jloop_n66444.(jloop_n66444, 0))
            JR.call(l_stringBuffer, :jm_append, ["}"])
            if (l_index < JR.int32(JR.alength(p_array) - 1)) do
                JR.call(l_stringBuffer, :jm_append, [", \n"])
            end
            jloop_n66409.(jloop_n66409, JR.int32(l_index + 1))
          end
        end
        jloop_n66409.(jloop_n66409, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end

  def jm_toString___3_3_3I(p_array) do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        (jloop_n66977 = fn jloop_n66977, l_index ->
          if (l_index < JR.alength(p_array)) do
            JR.call(l_stringBuffer, :jm_append, ["{"])
            (jloop_n67012 = fn jloop_n67012, l_index2 ->
              if (l_index2 < JR.alength(JR.aget(p_array, l_index))) do
                JR.call(l_stringBuffer, :jm_append, ["{"])
                (jloop_n67047 = fn jloop_n67047, l_index3 ->
                  if (l_index3 < JR.alength(JR.aget(JR.aget(p_array, l_index), l_index2))) do
                    JR.call(l_stringBuffer, :jm_appendint, [JR.int32(JR.aget(JR.aget(JR.aget(p_array, l_index), l_index2), l_index3))])
                    if (l_index3 < JR.int32(JR.alength(JR.aget(JR.aget(p_array, l_index), l_index2)) - 1)) do
                        JR.call(l_stringBuffer, :jm_append, [", "])
                    end
                    jloop_n67047.(jloop_n67047, JR.int32(l_index3 + 1))
                  end
                end
                jloop_n67047.(jloop_n67047, 0))
                JR.call(l_stringBuffer, :jm_append, ["}"])
                if (l_index2 < JR.int32(JR.alength(JR.aget(p_array, l_index)) - 1)) do
                    JR.call(l_stringBuffer, :jm_append, [", "])
                end
                jloop_n67012.(jloop_n67012, JR.int32(l_index2 + 1))
              end
            end
            jloop_n67012.(jloop_n67012, 0))
            JR.call(l_stringBuffer, :jm_append, ["}"])
            if (l_index < JR.int32(JR.alength(p_array) - 1)) do
                JR.call(l_stringBuffer, :jm_append, [", \n"])
            end
            jloop_n66977.(jloop_n66977, JR.int32(l_index + 1))
          end
        end
        jloop_n66977.(jloop_n66977, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


end


