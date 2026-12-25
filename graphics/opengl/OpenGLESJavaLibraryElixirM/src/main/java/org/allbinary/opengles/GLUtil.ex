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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_makeFloatBuffer), do: ByteBuffer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GLUtil.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :NULL_FLOAT_BUFFER, JR.call(ByteBuffer.jm_allocateDirect(0), :jm_asFloatBuffer, []))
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
    GLUtil.jstatic_instance()
  end


  def jm_makeFloatBuffer3(this, p_p_a, p_p_b, p_p_c) when is_number(p_p_a) and is_number(p_p_b) and is_number(p_p_c) do
    p_p_a = JR.f32(p_p_a)
    p_p_b = JR.f32(p_p_b)
    p_p_c = JR.f32(p_p_c)
    JR.method(fn ->
      _ = this
      _ = nil
        l_b = ByteBuffer.jm_allocateDirect(JR.int32(3 * JR.get(this, :BYTES_PER_FLOAT)))
        JR.call(l_b, :jm_order, [ByteOrder.jm_nativeOrder()])
        l_buffer = JR.call(l_b, :jm_asFloatBuffer, [])
        JR.call(l_buffer, :jm_put, [p_p_a])
        JR.call(l_buffer, :jm_put, [p_p_b])
        JR.call(l_buffer, :jm_put, [p_p_c])
        JR.call(this, :jm_position, [l_buffer, 0])
        throw({:jreturn, l_buffer})
    end)
  end


  def jm_makeFloatBuffer4(this, p_p_a, p_p_b, p_p_c, p_p_d) when is_number(p_p_a) and is_number(p_p_b) and is_number(p_p_c) and is_number(p_p_d) do
    p_p_a = JR.f32(p_p_a)
    p_p_b = JR.f32(p_p_b)
    p_p_c = JR.f32(p_p_c)
    p_p_d = JR.f32(p_p_d)
    JR.method(fn ->
      _ = this
      _ = nil
        l_b = ByteBuffer.jm_allocateDirect(JR.int32(4 * JR.get(this, :BYTES_PER_FLOAT)))
        JR.call(l_b, :jm_order, [ByteOrder.jm_nativeOrder()])
        l_buffer = JR.call(l_b, :jm_asFloatBuffer, [])
        JR.call(l_buffer, :jm_put, [p_p_a])
        JR.call(l_buffer, :jm_put, [p_p_b])
        JR.call(l_buffer, :jm_put, [p_p_c])
        JR.call(l_buffer, :jm_put, [p_p_d])
        JR.call(this, :jm_position, [l_buffer, 0])
        throw({:jreturn, l_buffer})
    end)
  end


  def jm_makeFloatBuffer(this, p_byteBuffer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_b = ByteBuffer.jm_allocateDirect((JR.call(p_byteBuffer, :jm_limit, []) * JR.get(this, :BYTES_PER_FLOAT)))
        JR.call(l_b, :jm_order, [ByteOrder.jm_nativeOrder()])
        l_buffer = JR.call(l_b, :jm_asFloatBuffer, [])
        JR.lset(f, :unsigned, 0)
        JR.lset(f, :v, 0.0)
        JR.jwhile(fn -> JR.call(p_byteBuffer, :jm_hasRemaining, []) end, fn ->
            JR.lset(f, :unsigned, Bitwise.band((JR.int32(JR.call(p_byteBuffer, :jm_get, []))), JR.int32(0xFF)))
            JR.lset(f, :v, JR.f32(((JR.i2f(JR.lget(f, :unsigned))) / 255.0)))
            JR.call(l_buffer, :jm_put, [JR.lget(f, :v)])
        end)
        JR.call(this, :jm_position, [l_buffer, 0])
        throw({:jreturn, l_buffer})
    end)
  end


  def jm_position(this, p_buffer, p_newPosition) when is_integer(p_newPosition) do
    _ = this
    JR.call(p_buffer, :jm_position, [p_newPosition])
  end


  def jm_rotateUVs(this, p_uvs, p_angleDegrees, p_pivotU, p_pivotV) when is_number(p_angleDegrees) and is_number(p_pivotU) and is_number(p_pivotV) do
    p_angleDegrees = JR.f32(p_angleDegrees)
    p_pivotU = JR.f32(p_pivotU)
    p_pivotV = JR.f32(p_pivotV)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_angleRad = :math.toRadians((p_angleDegrees * 1.0))
        l_cosA = :math.cos(l_angleRad)
        l_sinA = :math.sin(l_angleRad)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(p_uvs)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 2)) end, fn ->
            l_u = JR.aget(p_uvs, JR.lget(f, :i))
            l_v = JR.aget(p_uvs, JR.int32(JR.lget(f, :i) + 1))
            l_du = JR.f32((l_u - p_pivotU))
            l_dv = JR.f32((l_v - p_pivotV))
            l_ru = JR.f32((JR.f32(((((l_du * 1.0) * l_cosA) - ((l_dv * 1.0) * l_sinA)))) + p_pivotU))
            l_rv = JR.f32((JR.f32(((((l_du * 1.0) * l_sinA) + ((l_dv * 1.0) * l_cosA)))) + p_pivotV))
            JR.aset(p_uvs, JR.lget(f, :i), l_ru)
            JR.aset(p_uvs, JR.int32(JR.lget(f, :i) + 1), l_rv)
        end)
    end)
  end
end


