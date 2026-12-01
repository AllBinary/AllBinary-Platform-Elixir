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
# package org.allbinary.opengles

defmodule GLUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_makeFloatBuffer), do: ByteBuffer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> GLUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :BYTES_PER_FLOAT, 0)
    JR.put(this, :NULL_FLOAT_BUFFER, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :BYTES_PER_FLOAT, 4)
        JR.put(this, :NULL_FLOAT_BUFFER, JR.call(ByteBuffer.jm_allocateDirect(0), :jm_asFloatBuffer, []))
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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, GLUtil.jstatic_instance()})
    end)
  end


  def jm_makeFloatBuffer3(this, p_p_a, p_p_b, p_p_c) when is_number(p_p_a) and is_number(p_p_b) and is_number(p_p_c) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :p_a, p_p_a)
      JR.lset(f, :p_b, p_p_b)
      JR.lset(f, :p_c, p_p_c)
        JR.lset(f, :b, ByteBuffer.jm_allocateDirect(JR.int32(3 * JR.get(this, :BYTES_PER_FLOAT))))
        JR.call(JR.lget(f, :b), :jm_order, [ByteOrder.jm_nativeOrder()])
        JR.lset(f, :buffer, JR.call(JR.lget(f, :b), :jm_asFloatBuffer, []))
        JR.call(JR.lget(f, :buffer), :jm_put, [JR.lget(f, :p_a)])
        JR.call(JR.lget(f, :buffer), :jm_put, [JR.lget(f, :p_b)])
        JR.call(JR.lget(f, :buffer), :jm_put, [JR.lget(f, :p_c)])
        JR.call(this, :jm_position, [JR.lget(f, :buffer), 0])
        throw({:jreturn, JR.lget(f, :buffer)})
    end)
  end


  def jm_makeFloatBuffer4(this, p_p_a, p_p_b, p_p_c, p_p_d) when is_number(p_p_a) and is_number(p_p_b) and is_number(p_p_c) and is_number(p_p_d) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :p_a, p_p_a)
      JR.lset(f, :p_b, p_p_b)
      JR.lset(f, :p_c, p_p_c)
      JR.lset(f, :p_d, p_p_d)
        JR.lset(f, :b, ByteBuffer.jm_allocateDirect(JR.int32(4 * JR.get(this, :BYTES_PER_FLOAT))))
        JR.call(JR.lget(f, :b), :jm_order, [ByteOrder.jm_nativeOrder()])
        JR.lset(f, :buffer, JR.call(JR.lget(f, :b), :jm_asFloatBuffer, []))
        JR.call(JR.lget(f, :buffer), :jm_put, [JR.lget(f, :p_a)])
        JR.call(JR.lget(f, :buffer), :jm_put, [JR.lget(f, :p_b)])
        JR.call(JR.lget(f, :buffer), :jm_put, [JR.lget(f, :p_c)])
        JR.call(JR.lget(f, :buffer), :jm_put, [JR.lget(f, :p_d)])
        JR.call(this, :jm_position, [JR.lget(f, :buffer), 0])
        throw({:jreturn, JR.lget(f, :buffer)})
    end)
  end


  def jm_makeFloatBuffer(this, p_byteBuffer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :byteBuffer, p_byteBuffer)
        JR.lset(f, :b, ByteBuffer.jm_allocateDirect((JR.call(JR.lget(f, :byteBuffer), :jm_limit, []) * JR.get(this, :BYTES_PER_FLOAT))))
        JR.call(JR.lget(f, :b), :jm_order, [ByteOrder.jm_nativeOrder()])
        JR.lset(f, :buffer, JR.call(JR.lget(f, :b), :jm_asFloatBuffer, []))
        JR.lset(f, :unsigned, 0)
        JR.lset(f, :v, 0.0)
        JR.jwhile(fn -> JR.call(JR.lget(f, :byteBuffer), :jm_hasRemaining, []) end, fn ->
            JR.lset(f, :unsigned, Bitwise.band((JR.int32(JR.call(JR.lget(f, :byteBuffer), :jm_get, []))), JR.int32(0xFF)))
            JR.lset(f, :v, (((JR.lget(f, :unsigned) * 1.0)) / 255.0))
            JR.call(JR.lget(f, :buffer), :jm_put, [JR.lget(f, :v)])
        end)
        JR.call(this, :jm_position, [JR.lget(f, :buffer), 0])
        throw({:jreturn, JR.lget(f, :buffer)})
    end)
  end


  def jm_position(this, p_buffer, p_newPosition) when is_integer(p_newPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buffer, p_buffer)
      JR.lset(f, :newPosition, p_newPosition)
        throw({:jreturn, JR.call(JR.lget(f, :buffer), :jm_position, [JR.lget(f, :newPosition)])})
    end)
  end


  def jm_rotateUVs(this, p_uvs, p_angleDegrees, p_pivotU, p_pivotV) when is_number(p_angleDegrees) and is_number(p_pivotU) and is_number(p_pivotV) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :uvs, p_uvs)
      JR.lset(f, :angleDegrees, p_angleDegrees)
      JR.lset(f, :pivotU, p_pivotU)
      JR.lset(f, :pivotV, p_pivotV)
        JR.lset(f, :angleRad, :math.toRadians((JR.lget(f, :angleDegrees) * 1.0)))
        JR.lset(f, :cosA, :math.cos(JR.lget(f, :angleRad)))
        JR.lset(f, :sinA, :math.sin(JR.lget(f, :angleRad)))
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(JR.lget(f, :uvs))) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 2)) end, fn ->
            JR.lset(f, :u, JR.aget(JR.lget(f, :uvs), JR.lget(f, :i)))
            JR.lset(f, :v, JR.aget(JR.lget(f, :uvs), JR.int32(JR.lget(f, :i) + 1)))
            JR.lset(f, :du, (JR.lget(f, :u) - JR.lget(f, :pivotU)))
            JR.lset(f, :dv, (JR.lget(f, :v) - JR.lget(f, :pivotV)))
            JR.lset(f, :ru, JR.add((((((JR.lget(f, :du) * 1.0) * JR.lget(f, :cosA)) - ((JR.lget(f, :dv) * 1.0) * JR.lget(f, :sinA)))) * 1.0), JR.lget(f, :pivotU)))
            JR.lset(f, :rv, JR.add(((JR.add(((JR.lget(f, :du) * 1.0) * JR.lget(f, :sinA)), ((JR.lget(f, :dv) * 1.0) * JR.lget(f, :cosA)))) * 1.0), JR.lget(f, :pivotV)))
            JR.aset(JR.lget(f, :uvs), JR.lget(f, :i), JR.lget(f, :ru))
            JR.aset(JR.lget(f, :uvs), JR.int32(JR.lget(f, :i) + 1), JR.lget(f, :rv))
        end)
    end)
  end
end


