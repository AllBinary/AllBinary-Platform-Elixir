# Generated Code Do Not Modify
# package org.allbinary.animation

defmodule PGUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PGUtil.jnew()) end)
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
    PGUtil.jstatic_instance()
  end


  def jm_flattenCubicBezier(this, p_x0, p_y0, p_x1, p_y1, p_x2, p_y2, p_x3, p_y3, p_outX, p_outY, p_count, p_maxPoints) when is_integer(p_x0) and is_integer(p_y0) and is_integer(p_x1) and is_integer(p_y1) and is_integer(p_x2) and is_integer(p_y2) and is_integer(p_x3) and is_integer(p_y3) and is_integer(p_maxPoints) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fixedPoint = FixedPoint.jm_getInstance()
        l_steps = 10
        (jloop_n65871 = fn jloop_n65871, l_i ->
          if (l_i <= l_steps) do
            l_t = JR.call(l_fixedPoint, :jm_div, [JR.call(l_fixedPoint, :jm_toFixed, [(l_i * 1.0)]), JR.call(l_fixedPoint, :jm_toFixed, [l_steps])])
            l_mt = JR.int32(JR.get(l_fixedPoint, :ONE) - l_t)
            l_mt3 = JR.call(l_fixedPoint, :jm_mul, [JR.call(l_fixedPoint, :jm_mul, [l_mt, l_mt]), l_mt])
            l_mt2t3 = JR.int32(3 * JR.call(l_fixedPoint, :jm_mul, [JR.call(l_fixedPoint, :jm_mul, [l_mt, l_mt]), l_t]))
            l_mtt23 = JR.int32(3 * JR.call(l_fixedPoint, :jm_mul, [JR.call(l_fixedPoint, :jm_mul, [l_mt, l_t]), l_t]))
            l_t3 = JR.call(l_fixedPoint, :jm_mul, [JR.call(l_fixedPoint, :jm_mul, [l_t, l_t]), l_t])
            l_x = JR.int32(JR.int32(JR.int32(JR.call(l_fixedPoint, :jm_mul, [l_mt3, p_x0]) + JR.call(l_fixedPoint, :jm_mul, [l_mt2t3, p_x1])) + JR.call(l_fixedPoint, :jm_mul, [l_mtt23, p_x2])) + JR.call(l_fixedPoint, :jm_mul, [l_t3, p_x3]))
            l_y = JR.int32(JR.int32(JR.int32(JR.call(l_fixedPoint, :jm_mul, [l_mt3, p_y0]) + JR.call(l_fixedPoint, :jm_mul, [l_mt2t3, p_y1])) + JR.call(l_fixedPoint, :jm_mul, [l_mtt23, p_y2])) + JR.call(l_fixedPoint, :jm_mul, [l_t3, p_y3]))
            if (JR.aget(p_count, 0) < p_maxPoints) do
                JR.aset(p_outX, JR.aget(p_count, 0), l_x)
                JR.aset(p_outY, JR.aget(p_count, 0), l_y)
                JR.apostinc(p_count, 0, 1, :int32)
            end
            jloop_n65871.(jloop_n65871, JR.int32(l_i + 1))
          end
        end
        jloop_n65871.(jloop_n65871, 1))
    end)
  end
end


