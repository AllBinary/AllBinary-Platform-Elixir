# Generated Code Do Not Modify
# package org.allbinary.logic.string

defmodule StringMaker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_append), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :charArray, nil)
    JR.put(this, :currentLength, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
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
        JR.rput(this, :charArray, JR.anew(20, 0, "C"))
    end)
  end


  def jm_append(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringLength = JR.string_length(p_string)
        JR.call(this, :jm_ensureCapacity, [JR.int32(JR.get(this, :currentLength) + l_stringLength)])
        JR.get_chars(p_string, 0, l_stringLength, JR.get(this, :charArray), JR.get(this, :currentLength))
        JR.put(this, :currentLength, JR.int32(JR.get(this, :currentLength) + l_stringLength))
        throw({:jreturn, this})
    end)
  end


  def jm_appendchar(this, p_c) when is_integer(p_c) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_ensureCapacity, [JR.int32(JR.get(this, :currentLength) + 1)])
        JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), p_c)
        throw({:jreturn, this})
    end)
  end


  def jm_appendCharArray(this, p_charArray, p_start, p_end) when is_integer(p_start) and is_integer(p_end) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_ensureCapacity, [JR.int32(JR.get(this, :currentLength) + (JR.int32(p_end - p_start)))])
        (jloop_n67321 = fn jloop_n67321, l_index ->
          if (l_index < p_end) do
            JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), JR.aget(p_charArray, l_index))
            jloop_n67321.(jloop_n67321, JR.int32(l_index + 1))
          end
        end
        jloop_n67321.(jloop_n67321, p_start))
        throw({:jreturn, this})
    end)
  end


  def jm_appendbyte(this, p_b) when is_integer(p_b) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_append, [JR.str(p_b)])
        throw({:jreturn, this})
    end)
  end


  def jm_appendshort(this, p_b) when is_integer(p_b) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_append, [JR.str(p_b)])
        throw({:jreturn, this})
    end)
  end


  def jm_appendint(this, p_i) when is_integer(p_i) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_append, [JR.str(p_i)])
        throw({:jreturn, this})
    end)
  end


  def jm_appendlong(this, p_l) when is_integer(p_l) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_append, [JR.str(p_l)])
        throw({:jreturn, this})
    end)
  end


  def jm_appendfloat(this, p_f) when is_number(p_f) do
    p_f = JR.f32(p_f)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_append, [JR.fstr(p_f)])
        throw({:jreturn, this})
    end)
  end


  def jm_appendboolean(this, p_bool) when is_boolean(p_bool) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_bool do
            JR.call(this, :jm_ensureCapacity, [JR.int32(JR.get(this, :currentLength) + 4)])
            JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), ?t)
            JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), ?r)
            JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), ?u)
            JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), ?e)
        else
            JR.call(this, :jm_ensureCapacity, [JR.int32(JR.get(this, :currentLength) + 5)])
            JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), ?f)
            JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), ?a)
            JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), ?l)
            JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), ?s)
            JR.aset(JR.get(this, :charArray), JR.postinc(this, :currentLength, 1, :int32), ?e)
        end
        throw({:jreturn, this})
    end)
  end


  def jm_ensureCapacity(this, p_minSize) when is_integer(p_minSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_oldCapacity = JR.alength(JR.get(this, :charArray))
        if (p_minSize > l_oldCapacity) do
            JR.lset(f, :newCapacity, JR.int32(l_oldCapacity * 3))
            if (JR.lget(f, :newCapacity) < p_minSize) do
                JR.lset(f, :newCapacity, p_minSize)
            end
            l_copy = JR.anew(JR.lget(f, :newCapacity), 0, "C")
            l_min = JR.call(this, :jm_min, [JR.alength(JR.get(this, :charArray)), JR.lget(f, :newCapacity)])
            JR.arraycopy(JR.get(this, :charArray), 0, l_copy, 0, l_min)
            JR.rput(this, :charArray, l_copy)
        end
    end)
  end


  def jm_min(this, p_value, p_value2) when is_integer(p_value) and is_integer(p_value2) do
    _ = this
    (if ((p_value <= p_value2)), do: p_value, else: p_value2)
  end


  def jm_delete(this, p_start, p_end) when is_integer(p_start) and is_integer(p_end) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :currentLength, JR.int32(JR.get(this, :currentLength) - (JR.int32(p_end - p_start))))
        throw({:jreturn, this})
    end)
  end


  def jm_length(this) do
    _ = this
    JR.get(this, :currentLength)
  end


  def jm_toString(this) do
    _ = this
    JR.from_chars(JR.get(this, :charArray), 0, JR.get(this, :currentLength))
  end
end


