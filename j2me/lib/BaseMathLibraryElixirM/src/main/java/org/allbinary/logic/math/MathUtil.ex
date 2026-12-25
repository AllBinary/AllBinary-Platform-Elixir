# Generated Code Do Not Modify
# package org.allbinary.logic.math

defmodule MathUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(MathUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :ACCURACY, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :ACCURACY, 100)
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
    MathUtil.jstatic_instance()
  end


  def jm_getTotalDigits(this, p_digits) when is_integer(p_digits) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :digits, p_digits)
        JR.lset(f, :total, 0)
        JR.jwhile(fn -> (JR.lget(f, :digits) > 0) end, fn ->
            JR.lset(f, :digits, div(JR.lget(f, :digits), 10))
            JR.lpostinc(f, :total, 1, :int32)
        end)
        throw({:jreturn, JR.lget(f, :total)})
    end)
  end


  def jm_sqrt(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_value <= 1) do
            throw({:jreturn, p_value})
        end
        JR.lset(f, :accumulated, Bitwise.bsr(p_value, 1))
        JR.lset(f, :result, Bitwise.bsr((JR.int32(JR.lget(f, :accumulated) + (JR.idiv(p_value, JR.lget(f, :accumulated))))), 1))
        JR.jdo(fn ->
            JR.lset(f, :accumulated, JR.lget(f, :result))
            JR.lset(f, :result, Bitwise.bsr((JR.int32(JR.lget(f, :accumulated) + (JR.idiv(p_value, JR.lget(f, :accumulated))))), 1))
        end, fn -> (JR.lget(f, :accumulated) > JR.lget(f, :result)) end)
        throw({:jreturn, JR.lget(f, :accumulated)})
    end)
  end


  def jm_sqrtd(this, p_x) when is_integer(p_x) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_x == 0) do
            throw({:jreturn, (0.0 * 1.0)})
        end
        if (p_x < 0) do
            throw({:jreturn, (-1.0 * 1.0)})
        end
        JR.lset(f, :result, (p_x * 1.0))
        (jloop_n66453 = fn jloop_n66453, l_index ->
          if (l_index < JR.get(this, :ACCURACY)) do
            JR.lset(f, :result, (((JR.lget(f, :result) + (JR.fdiv((p_x * 1.0), JR.lget(f, :result))))) / 2.0))
            jloop_n66453.(jloop_n66453, JR.int32(l_index + 1))
          end
        end
        jloop_n66453.(jloop_n66453, 0))
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_abs(this, p_value) when is_integer(p_value) do
    _ = this
    (if ((p_value < 0)), do: JR.int32(-p_value), else: p_value)
  end


  def jm_abslong(this, p_value) when is_integer(p_value) do
    _ = this
    (if ((p_value < 0)), do: JR.int64(-p_value), else: p_value)
  end


  def jm_min(this, p_value, p_value2) when is_integer(p_value) and is_integer(p_value2) do
    _ = this
    (if ((p_value <= p_value2)), do: p_value, else: p_value2)
  end


  def jm_max(this, p_value, p_value2) when is_integer(p_value) and is_integer(p_value2) do
    _ = this
    (if ((p_value >= p_value2)), do: p_value, else: p_value2)
  end
end


