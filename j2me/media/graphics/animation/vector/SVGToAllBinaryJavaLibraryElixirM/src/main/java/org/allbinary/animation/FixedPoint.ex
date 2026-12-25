# Generated Code Do Not Modify
# package org.allbinary.animation

defmodule FixedPoint do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(FixedPoint.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :ONE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :ONE, JR.int32(Bitwise.bsl(1, 16)))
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
    FixedPoint.jstatic_instance()
  end


  def jm_toFixed(this, p_val) when is_number(p_val) do
    cond do
      true -> jm_toFixed__F(this, p_val)
    end
  end

  # Java overload toFixed(FLOAT val) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_toFixed__D(this, p_val) when is_number(p_val) do
    p_val = p_val * 1.0
    _ = this
    JR.int32(JR.d2i(((p_val * 65536.0))))
  end

  def jm_toFixed__F(this, p_val) when is_number(p_val) do
    p_val = JR.f32(p_val)
    _ = this
    JR.int32(JR.d2i(((p_val * 65536.0))))
  end



  def jm_mul(this, p_a, p_b) when is_integer(p_a) and is_integer(p_b) do
    _ = this
    JR.int32((Bitwise.bsr((JR.int64(p_a * p_b)), 16)))
  end


  def jm_div(this, p_a, p_b) when is_integer(p_a) and is_integer(p_b) do
    _ = this
    JR.int32((JR.ldiv((JR.int64(Bitwise.bsl((p_a), 16))), p_b)))
  end


  def jm_toInt(this, p_fixed) when is_integer(p_fixed) do
    _ = this
    Bitwise.bsr(p_fixed, 16)
  end
end


