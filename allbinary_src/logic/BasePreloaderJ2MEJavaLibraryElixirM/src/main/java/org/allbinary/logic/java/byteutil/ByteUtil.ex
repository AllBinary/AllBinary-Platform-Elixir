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
# package org.allbinary.logic.java.byteutil

defmodule ByteUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ByteUtil.jnew()) end)
    end)
    nil
  end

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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ByteUtil.jstatic_instance()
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


  def jm_xor(this, p_array, p_mask) when is_integer(p_mask) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_bytes = JR.anew(JR.alength(p_array), 0, "B")
        l_size = JR.alength(p_array)
        JR.lset(f, :index, 0)
        JR.lset(f, :currentByte, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < l_size) end, fn ->
            JR.lset(f, :currentByte, JR.aget(p_array, JR.lget(f, :index)))
            JR.aset(l_bytes, JR.lget(f, :index), JR.int8((Bitwise.bxor(JR.lget(f, :currentByte), p_mask))))
            JR.lpostinc(f, :index, 1, :int32)
        end)
        throw({:jreturn, l_bytes})
    end)
  end


  def jm_not(this, p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_bytes = JR.anew(JR.alength(p_array), 0, "B")
        l_size = JR.alength(p_array)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < l_size) end, fn ->
            JR.aset(l_bytes, JR.lget(f, :index), JR.int8(Bitwise.bnot(JR.aget(p_array, JR.lget(f, :index)))))
            JR.lpostinc(f, :index, 1, :int32)
        end)
        throw({:jreturn, l_bytes})
    end)
  end


  def jm_xorByte(this, p_array, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :mask, 0)
        if (p_index == 0) do
            JR.lset(f, :mask, 1)
        end
        if (p_index == 1) do
            JR.lset(f, :mask, 2)
        end
        if (p_index == 2) do
            JR.lset(f, :mask, 4)
        end
        if (p_index == 3) do
            JR.lset(f, :mask, 8)
        end
        if (p_index == 4) do
            JR.lset(f, :mask, 16)
        end
        if (p_index == 5) do
            JR.lset(f, :mask, 32)
        end
        if (p_index == 6) do
            JR.lset(f, :mask, 64)
        end
        if (p_index == 7) do
            JR.lset(f, :mask, JR.int8(-127))
        end
        throw({:jreturn, JR.call(this, :jm_xor, [p_array, JR.lget(f, :mask)])})
    end)
  end


  def jm_compare(this, p_newByteArray, p_oldByteArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(p_newByteArray) != JR.alength(p_oldByteArray)) do
            throw({:jreturn, false})
        else
            nil
        end
        l_size = JR.alength(p_newByteArray)
        (jloop_n67089 = fn jloop_n67089, l_index ->
          if (l_index < l_size) do
            if (JR.aget(p_newByteArray, l_index) != JR.aget(p_oldByteArray, l_index)) do
                throw({:jreturn, false})
            end
            jloop_n67089.(jloop_n67089, JR.int32(l_index + 1))
          end
        end
        jloop_n67089.(jloop_n67089, 0))
        throw({:jreturn, true})
    end)
  end


  def jm_compareWithStats(this, p_newByteArray, p_newSize, p_oldByteArray, p_stats) when is_integer(p_newSize) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_newSize != JR.alength(p_oldByteArray)) do
            JR.aset(p_stats, 0, -1)
            JR.aset(p_stats, 2, p_newSize)
            JR.aset(p_stats, 3, JR.alength(p_oldByteArray))
            throw({:jreturn, false})
        else
            JR.aset(p_stats, 0, p_newSize)
        end
        JR.aset(p_stats, 1, 0)
        l_size = p_newSize
        (jloop_n67577 = fn jloop_n67577, l_index ->
          if (l_index < l_size) do
            if (JR.aget(p_newByteArray, l_index) != JR.aget(p_oldByteArray, l_index)) do
                throw({:jreturn, false})
            end
            JR.apostinc(p_stats, 1, 1, :int32)
            jloop_n67577.(jloop_n67577, JR.int32(l_index + 1))
          end
        end
        jloop_n67577.(jloop_n67577, 0))
        throw({:jreturn, true})
    end)
  end
end


