# Generated Code Do Not Modify
# package org.allbinary.animation

defmodule FixedPoint do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> FixedPoint.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, FixedPoint.jstatic_instance()})
    end)
  end


  def jm_toFixed(this, p_val) when is_number(p_val) do
    cond do
      true -> jm_toFixed__F(this, p_val)
    end
  end

  # Java overload toFixed(FLOAT val) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_toFixed__D(this, p_val) when is_number(p_val) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :val, p_val)
        throw({:jreturn, JR.int32(JR.d2i(((JR.lget(f, :val) * 65536.0))))})
    end)
  end

  def jm_toFixed__F(this, p_val) when is_number(p_val) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :val, p_val)
        throw({:jreturn, JR.int32(JR.d2i(((JR.lget(f, :val) * 65536.0))))})
    end)
  end



  def jm_mul(this, p_a, p_b) when is_integer(p_a) and is_integer(p_b) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :a, p_a)
      JR.lset(f, :b, p_b)
        throw({:jreturn, JR.int32((Bitwise.bsr((JR.int64(JR.lget(f, :a) * JR.lget(f, :b))), 16)))})
    end)
  end


  def jm_div(this, p_a, p_b) when is_integer(p_a) and is_integer(p_b) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :a, p_a)
      JR.lset(f, :b, p_b)
        throw({:jreturn, JR.int32((div((JR.int64(Bitwise.bsl((JR.lget(f, :a)), 16))), JR.lget(f, :b))))})
    end)
  end


  def jm_toInt(this, p_fixed) when is_integer(p_fixed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :fixed, p_fixed)
        throw({:jreturn, Bitwise.bsr(JR.lget(f, :fixed), 16)})
    end)
  end
end


