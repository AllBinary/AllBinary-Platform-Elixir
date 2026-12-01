# Generated Code Do Not Modify
# package org.allbinary.animation

defmodule PathParser do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_tokenize, 1), do: true
  def jstatic_method?(:jm_parsePath, 4), do: true
  def jstatic_method?(:jm_isCommand, 1), do: true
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_tokenize(p_d) when (is_binary(p_d) or is_nil(p_d)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :d, p_d)
        JR.lset(f, :tokens, BasicArrayListD.jnew())
        JR.lset(f, :sb, StringBuffer.jnew())
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < byte_size(JR.lget(f, :d))) end, fn -> JR.lpostinc(f, :i, 1) end, fn ->
            JR.lset(f, :c, JR.char_at(JR.lget(f, :d), JR.lget(f, :i)))
            if (((((JR.lget(f, :c) == ?\s) || (JR.lget(f, :c) == ?,)) || (JR.lget(f, :c) == ?\t)) || (JR.lget(f, :c) == ?\n)) || (JR.lget(f, :c) == ?\r)) do
                if (JR.call(JR.lget(f, :sb), :jm_length, []) > 0) do
                    JR.call(JR.lget(f, :tokens), :jm_add, [JR.call(JR.lget(f, :sb), :jm_toString, [])])
                    JR.call(JR.lget(f, :sb), :jm_setLength, [0])
                end
            else
                if ((((((((((JR.lget(f, :c) == ?M) || (JR.lget(f, :c) == ?m)) || (JR.lget(f, :c) == ?L)) || (JR.lget(f, :c) == ?l)) || (JR.lget(f, :c) == ?V)) || (JR.lget(f, :c) == ?v)) || (JR.lget(f, :c) == ?C)) || (JR.lget(f, :c) == ?c)) || (JR.lget(f, :c) == ?Z)) || (JR.lget(f, :c) == ?z)) do
                if (JR.call(JR.lget(f, :sb), :jm_length, []) > 0) do
                    JR.call(JR.lget(f, :tokens), :jm_add, [JR.call(JR.lget(f, :sb), :jm_toString, [])])
                    JR.call(JR.lget(f, :sb), :jm_setLength, [0])
                end
                JR.call(JR.lget(f, :tokens), :jm_add, [JR.char_str(JR.lget(f, :c))])
            else
                StringBuffer.jm_appendChar(JR.lget(f, :sb), JR.lget(f, :c))
            end
            end
        end)
        if (JR.call(JR.lget(f, :sb), :jm_length, []) > 0) do
            JR.call(JR.lget(f, :tokens), :jm_add, [JR.call(JR.lget(f, :sb), :jm_toString, [])])
        end
        JR.lset(f, :res, JR.anew(JR.call(JR.lget(f, :tokens), :jm_size, []), nil))
        JR.call(JR.lget(f, :tokens), :jm_toArrayType, [JR.lget(f, :res)])
        throw({:jreturn, JR.lget(f, :res)})
    end)
  end


  def jm_parsePath(p_d, p_outX, p_outY, p_maxPoints) when (is_binary(p_d) or is_nil(p_d)) and is_integer(p_maxPoints) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :d, p_d)
      JR.lset(f, :outX, p_outX)
      JR.lset(f, :outY, p_outY)
      JR.lset(f, :maxPoints, p_maxPoints)
        JR.lset(f, :tokens, PathParser.jm_tokenize(JR.lget(f, :d)))
        JR.lset(f, :count, JR.afrom([0]))
        JR.lset(f, :fixedPoint, FixedPoint.jm_getInstance())
        JR.lset(f, :curX, 0)
        JR.lset(f, :curY, 0)
        JR.lset(f, :startX, 0)
        JR.lset(f, :startY, 0)
        JR.lset(f, :idx, 0)
        JR.jwhile(fn -> (JR.lget(f, :idx) < JR.alength(JR.lget(f, :tokens))) end, fn ->
            JR.lset(f, :tok, JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1)))
            JR.lset(f, :cmd, JR.char_at(JR.lget(f, :tok), 0))
            if ((JR.lget(f, :cmd) == ?M) || (JR.lget(f, :cmd) == ?m)) do
                JR.lset(f, :x, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                JR.lset(f, :y, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                if (JR.lget(f, :cmd) == ?m) do
                    JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.lget(f, :curX)))
                    JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :curY)))
                end
                JR.lset(f, :curX, JR.lget(f, :x))
                JR.lset(f, :curY, JR.lget(f, :y))
                JR.lset(f, :startX, JR.lget(f, :x))
                JR.lset(f, :startY, JR.lget(f, :y))
                JR.aset(JR.lget(f, :outX), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curX))
                JR.aset(JR.lget(f, :outY), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curY))
                JR.apostinc(JR.lget(f, :count), 0, 1)
            else
                if ((JR.lget(f, :cmd) == ?L) || (JR.lget(f, :cmd) == ?l)) do
                JR.lset(f, :x, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                JR.lset(f, :y, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                if (JR.lget(f, :cmd) == ?l) do
                    JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.lget(f, :curX)))
                    JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :curY)))
                end
                JR.lset(f, :curX, JR.lget(f, :x))
                JR.lset(f, :curY, JR.lget(f, :y))
                JR.aset(JR.lget(f, :outX), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curX))
                JR.aset(JR.lget(f, :outY), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curY))
                JR.apostinc(JR.lget(f, :count), 0, 1)
            else
                if ((JR.lget(f, :cmd) == ?V) || (JR.lget(f, :cmd) == ?v)) do
                JR.lset(f, :y, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                if (JR.lget(f, :cmd) == ?v) do
                    JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :curY)))
                end
                JR.lset(f, :curY, JR.lget(f, :y))
                JR.aset(JR.lget(f, :outX), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curX))
                JR.aset(JR.lget(f, :outY), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curY))
                JR.apostinc(JR.lget(f, :count), 0, 1)
            else
                if ((JR.lget(f, :cmd) == ?C) || (JR.lget(f, :cmd) == ?c)) do
                JR.lset(f, :x1, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                JR.lset(f, :y1, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                JR.lset(f, :x2, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                JR.lset(f, :y2, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                JR.lset(f, :x3, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                JR.lset(f, :y3, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                if (JR.lget(f, :cmd) == ?c) do
                    JR.lset(f, :x1, JR.int32(JR.lget(f, :x1) + JR.lget(f, :curX)))
                    JR.lset(f, :y1, JR.int32(JR.lget(f, :y1) + JR.lget(f, :curY)))
                    JR.lset(f, :x2, JR.int32(JR.lget(f, :x2) + JR.lget(f, :curX)))
                    JR.lset(f, :y2, JR.int32(JR.lget(f, :y2) + JR.lget(f, :curY)))
                    JR.lset(f, :x3, JR.int32(JR.lget(f, :x3) + JR.lget(f, :curX)))
                    JR.lset(f, :y3, JR.int32(JR.lget(f, :y3) + JR.lget(f, :curY)))
                end
                JR.call(PGUtil.jm_getInstance(), :jm_flattenCubicBezier, [JR.lget(f, :curX), JR.lget(f, :curY), JR.lget(f, :x1), JR.lget(f, :y1), JR.lget(f, :x2), JR.lget(f, :y2), JR.lget(f, :x3), JR.lget(f, :y3), JR.lget(f, :outX), JR.lget(f, :outY), JR.lget(f, :count), JR.lget(f, :maxPoints)])
                JR.lset(f, :curX, JR.lget(f, :x3))
                JR.lset(f, :curY, JR.lget(f, :y3))
            else
                if ((JR.lget(f, :cmd) == ?Z) || (JR.lget(f, :cmd) == ?z)) do
                JR.lset(f, :curX, JR.lget(f, :startX))
                JR.lset(f, :curY, JR.lget(f, :startY))
                JR.aset(JR.lget(f, :outX), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curX))
                JR.aset(JR.lget(f, :outY), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curY))
                JR.apostinc(JR.lget(f, :count), 0, 1)
            end
            end
            end
            end
            end
            JR.jwhile(fn -> ((JR.lget(f, :idx) < JR.alength(JR.lget(f, :tokens))) && !PathParser.jm_isCommand(JR.aget(JR.lget(f, :tokens), JR.lget(f, :idx)))) end, fn ->
                if ((((JR.lget(f, :cmd) == ?M) || (JR.lget(f, :cmd) == ?m)) || (JR.lget(f, :cmd) == ?L)) || (JR.lget(f, :cmd) == ?l)) do
                    JR.lset(f, :x, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                    JR.lset(f, :y, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                    if ((JR.lget(f, :cmd) == ?m) || (JR.lget(f, :cmd) == ?l)) do
                        JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.lget(f, :curX)))
                        JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :curY)))
                    end
                    JR.lset(f, :curX, JR.lget(f, :x))
                    JR.lset(f, :curY, JR.lget(f, :y))
                    JR.aset(JR.lget(f, :outX), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curX))
                    JR.aset(JR.lget(f, :outY), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curY))
                    JR.apostinc(JR.lget(f, :count), 0, 1)
                else
                    if ((JR.lget(f, :cmd) == ?V) || (JR.lget(f, :cmd) == ?v)) do
                    JR.lset(f, :y, JR.call(JR.lget(f, :fixedPoint), :jm_toFixed, [String.to_float(String.trim(JR.aget(JR.lget(f, :tokens), JR.lpostinc(f, :idx, 1))))]))
                    if (JR.lget(f, :cmd) == ?v) do
                        JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :curY)))
                    end
                    JR.lset(f, :curY, JR.lget(f, :y))
                    JR.aset(JR.lget(f, :outX), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curX))
                    JR.aset(JR.lget(f, :outY), JR.aget(JR.lget(f, :count), 0), JR.lget(f, :curY))
                    JR.apostinc(JR.lget(f, :count), 0, 1)
                end
                end
            end)
        end)
        throw({:jreturn, JR.aget(JR.lget(f, :count), 0)})
    end)
  end


  def jm_isCommand(p_tok) when (is_binary(p_tok) or is_nil(p_tok)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :tok, p_tok)
        JR.lset(f, :c, JR.char_at(JR.lget(f, :tok), 0))
        throw({:jreturn, (JR.index_of("MmLlVvCcZz", JR.lget(f, :c)) >= 0)})
    end)
  end
end


