# Generated Code Do Not Modify
# package org.allbinary.animation

defmodule PathParser do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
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
      _ = nil
        l_tokens = BasicArrayListD.jnew()
        l_sb = StringBuffer.jnew()
        (jloop_n67832 = fn jloop_n67832, l_i ->
          if (l_i < JR.string_length(p_d)) do
            l_c = JR.char_at(p_d, l_i)
            if (((((l_c == ?\s) || (l_c == ?,)) || (l_c == ?\t)) || (l_c == ?\n)) || (l_c == ?\r)) do
                if (JR.call(l_sb, :jm_length, []) > 0) do
                    JR.call(l_tokens, :jm_add, [JR.call(l_sb, :jm_toString, [])])
                    JR.call(l_sb, :jm_setLength, [0])
                end
            else
                if ((((((((((l_c == ?M) || (l_c == ?m)) || (l_c == ?L)) || (l_c == ?l)) || (l_c == ?V)) || (l_c == ?v)) || (l_c == ?C)) || (l_c == ?c)) || (l_c == ?Z)) || (l_c == ?z)) do
                if (JR.call(l_sb, :jm_length, []) > 0) do
                    JR.call(l_tokens, :jm_add, [JR.call(l_sb, :jm_toString, [])])
                    JR.call(l_sb, :jm_setLength, [0])
                end
                JR.call(l_tokens, :jm_add, [JR.char_str(l_c)])
            else
                StringBuffer.jm_appendChar(l_sb, l_c)
            end
            end
            jloop_n67832.(jloop_n67832, JR.int32(l_i + 1))
          end
        end
        jloop_n67832.(jloop_n67832, 0))
        if (JR.call(l_sb, :jm_length, []) > 0) do
            JR.call(l_tokens, :jm_add, [JR.call(l_sb, :jm_toString, [])])
        end
        l_res = JR.anew(JR.call(l_tokens, :jm_size, []), nil)
        JR.call(l_tokens, :jm_toArrayType, [l_res])
        throw({:jreturn, l_res})
    end)
  end


  def jm_parsePath(p_d, p_outX, p_outY, p_maxPoints) when (is_binary(p_d) or is_nil(p_d)) and is_integer(p_maxPoints) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_tokens = PathParser.jm_tokenize(p_d)
        l_count = JR.afrom([0])
        l_fixedPoint = FixedPoint.jm_getInstance()
        JR.lset(f, :curX, 0)
        JR.lset(f, :curY, 0)
        JR.lset(f, :startX, 0)
        JR.lset(f, :startY, 0)
        JR.lset(f, :idx, 0)
        JR.jwhile(fn -> (JR.lget(f, :idx) < JR.alength(l_tokens)) end, fn ->
            l_tok = JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))
            l_cmd = JR.char_at(l_tok, 0)
            if ((l_cmd == ?M) || (l_cmd == ?m)) do
                JR.lset(f, :x, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                JR.lset(f, :y, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                if (l_cmd == ?m) do
                    JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.lget(f, :curX)))
                    JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :curY)))
                end
                JR.lset(f, :curX, JR.lget(f, :x))
                JR.lset(f, :curY, JR.lget(f, :y))
                JR.lset(f, :startX, JR.lget(f, :x))
                JR.lset(f, :startY, JR.lget(f, :y))
                JR.aset(p_outX, JR.aget(l_count, 0), JR.lget(f, :curX))
                JR.aset(p_outY, JR.aget(l_count, 0), JR.lget(f, :curY))
                JR.apostinc(l_count, 0, 1, :int32)
            else
                if ((l_cmd == ?L) || (l_cmd == ?l)) do
                JR.lset(f, :x, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                JR.lset(f, :y, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                if (l_cmd == ?l) do
                    JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.lget(f, :curX)))
                    JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :curY)))
                end
                JR.lset(f, :curX, JR.lget(f, :x))
                JR.lset(f, :curY, JR.lget(f, :y))
                JR.aset(p_outX, JR.aget(l_count, 0), JR.lget(f, :curX))
                JR.aset(p_outY, JR.aget(l_count, 0), JR.lget(f, :curY))
                JR.apostinc(l_count, 0, 1, :int32)
            else
                if ((l_cmd == ?V) || (l_cmd == ?v)) do
                JR.lset(f, :y, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                if (l_cmd == ?v) do
                    JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :curY)))
                end
                JR.lset(f, :curY, JR.lget(f, :y))
                JR.aset(p_outX, JR.aget(l_count, 0), JR.lget(f, :curX))
                JR.aset(p_outY, JR.aget(l_count, 0), JR.lget(f, :curY))
                JR.apostinc(l_count, 0, 1, :int32)
            else
                if ((l_cmd == ?C) || (l_cmd == ?c)) do
                JR.lset(f, :x1, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                JR.lset(f, :y1, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                JR.lset(f, :x2, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                JR.lset(f, :y2, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                JR.lset(f, :x3, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                JR.lset(f, :y3, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                if (l_cmd == ?c) do
                    JR.lset(f, :x1, JR.int32(JR.lget(f, :x1) + JR.lget(f, :curX)))
                    JR.lset(f, :y1, JR.int32(JR.lget(f, :y1) + JR.lget(f, :curY)))
                    JR.lset(f, :x2, JR.int32(JR.lget(f, :x2) + JR.lget(f, :curX)))
                    JR.lset(f, :y2, JR.int32(JR.lget(f, :y2) + JR.lget(f, :curY)))
                    JR.lset(f, :x3, JR.int32(JR.lget(f, :x3) + JR.lget(f, :curX)))
                    JR.lset(f, :y3, JR.int32(JR.lget(f, :y3) + JR.lget(f, :curY)))
                end
                JR.call(PGUtil.jm_getInstance(), :jm_flattenCubicBezier, [JR.lget(f, :curX), JR.lget(f, :curY), JR.lget(f, :x1), JR.lget(f, :y1), JR.lget(f, :x2), JR.lget(f, :y2), JR.lget(f, :x3), JR.lget(f, :y3), p_outX, p_outY, l_count, p_maxPoints])
                JR.lset(f, :curX, JR.lget(f, :x3))
                JR.lset(f, :curY, JR.lget(f, :y3))
            else
                if ((l_cmd == ?Z) || (l_cmd == ?z)) do
                JR.lset(f, :curX, JR.lget(f, :startX))
                JR.lset(f, :curY, JR.lget(f, :startY))
                JR.aset(p_outX, JR.aget(l_count, 0), JR.lget(f, :curX))
                JR.aset(p_outY, JR.aget(l_count, 0), JR.lget(f, :curY))
                JR.apostinc(l_count, 0, 1, :int32)
            end
            end
            end
            end
            end
            JR.jwhile(fn -> ((JR.lget(f, :idx) < JR.alength(l_tokens)) && !PathParser.jm_isCommand(JR.aget(l_tokens, JR.lget(f, :idx)))) end, fn ->
                if ((((l_cmd == ?M) || (l_cmd == ?m)) || (l_cmd == ?L)) || (l_cmd == ?l)) do
                    JR.lset(f, :x, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                    JR.lset(f, :y, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                    if ((l_cmd == ?m) || (l_cmd == ?l)) do
                        JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.lget(f, :curX)))
                        JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :curY)))
                    end
                    JR.lset(f, :curX, JR.lget(f, :x))
                    JR.lset(f, :curY, JR.lget(f, :y))
                    JR.aset(p_outX, JR.aget(l_count, 0), JR.lget(f, :curX))
                    JR.aset(p_outY, JR.aget(l_count, 0), JR.lget(f, :curY))
                    JR.apostinc(l_count, 0, 1, :int32)
                else
                    if ((l_cmd == ?V) || (l_cmd == ?v)) do
                    JR.lset(f, :y, JR.call(l_fixedPoint, :jm_toFixed, [String.to_float(String.trim(JR.aget(l_tokens, JR.lpostinc(f, :idx, 1, :int32))))]))
                    if (l_cmd == ?v) do
                        JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :curY)))
                    end
                    JR.lset(f, :curY, JR.lget(f, :y))
                    JR.aset(p_outX, JR.aget(l_count, 0), JR.lget(f, :curX))
                    JR.aset(p_outY, JR.aget(l_count, 0), JR.lget(f, :curY))
                    JR.apostinc(l_count, 0, 1, :int32)
                end
                end
            end)
        end)
        throw({:jreturn, JR.aget(l_count, 0)})
    end)
  end


  def jm_isCommand(p_tok) when (is_binary(p_tok) or is_nil(p_tok)) do
    JR.method(fn ->
      _ = nil
        l_c = JR.char_at(p_tok, 0)
        throw({:jreturn, (JR.index_of("MmLlVvCcZz", l_c) >= 0)})
    end)
  end
end


