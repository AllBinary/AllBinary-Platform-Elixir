# Generated Code Do Not Modify
# package org.allbinary.animation

defmodule PGUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> PGUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, PGUtil.jstatic_instance()})
    end)
  end


  def jm_flattenCubicBezier(this, p_x0, p_y0, p_x1, p_y1, p_x2, p_y2, p_x3, p_y3, p_outX, p_outY, p_count, p_maxPoints) when is_integer(p_x0) and is_integer(p_y0) and is_integer(p_x1) and is_integer(p_y1) and is_integer(p_x2) and is_integer(p_y2) and is_integer(p_x3) and is_integer(p_y3) and is_integer(p_maxPoints) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x0, p_x0)
      JR.lset(f, :y0, p_y0)
      JR.lset(f, :x1, p_x1)
      JR.lset(f, :y1, p_y1)
      JR.lset(f, :x2, p_x2)
      JR.lset(f, :y2, p_y2)
      JR.lset(f, :x3, p_x3)
      JR.lset(f, :y3, p_y3)
      JR.lset(f, :outX, p_outX)
      JR.lset(f, :outY, p_outY)
      JR.lset(f, :count, p_count)
      JR.lset(f, :maxPoints, p_maxPoints)
        JR.lset(f, :fixedPoint, FixedPoint.jm_getInstance())
        JR.lset(f, :steps, 10)
        JR.lset(f, :i, 1)
        JR.jfor(fn -> (JR.lget(f, :i) <= JR.lget(f, :steps)) end, fn -> JR.lpostinc(f, :i, 1) end, fn ->
            JR.lset(f, :t, JR.call(JR.lget(f, :fixedPoint), :jm_div, [JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [(JR.lget(f, :i) * 1.0)]), JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [JR.lget(f, :steps)])]))
            JR.lset(f, :mt, (JR.get(JR.lget(f, :fixedPoint), :ONE) - JR.lget(f, :t)))
            JR.lset(f, :mt3, JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :mt), JR.lget(f, :mt)]), JR.lget(f, :mt)]))
            JR.lset(f, :mt2t3, (3 * JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :mt), JR.lget(f, :mt)]), JR.lget(f, :t)])))
            JR.lset(f, :mtt23, (3 * JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :mt), JR.lget(f, :t)]), JR.lget(f, :t)])))
            JR.lset(f, :t3, JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :t), JR.lget(f, :t)]), JR.lget(f, :t)]))
            JR.lset(f, :x, JR.add(JR.add(JR.add(JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :mt3), JR.lget(f, :x0)]), JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :mt2t3), JR.lget(f, :x1)])), JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :mtt23), JR.lget(f, :x2)])), JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :t3), JR.lget(f, :x3)])))
            JR.lset(f, :y, JR.add(JR.add(JR.add(JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :mt3), JR.lget(f, :y0)]), JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :mt2t3), JR.lget(f, :y1)])), JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :mtt23), JR.lget(f, :y2)])), JR.call(JR.lget(f, :fixedPoint), :jm_mul, [JR.lget(f, :t3), JR.lget(f, :y3)])))
            if (JR.aget(JR.lget(f, :count), 0) < JR.lget(f, :maxPoints)) do
                JR.aset(JR.lget(f, :outX), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :x))
                JR.aset(JR.lget(f, :outY), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :y))
                JR.apostinc(JR.lget(f, :count), 0, 1)
            end
        end)
    end)
  end
end


