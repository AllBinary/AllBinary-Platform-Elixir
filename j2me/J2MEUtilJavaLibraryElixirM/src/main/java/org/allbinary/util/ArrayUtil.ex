# Generated Code Do Not Modify
# package org.allbinary.util

defmodule ArrayUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ArrayUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :mathUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :mathUtil, MathUtil.jm_getInstance())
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
    ArrayUtil.jstatic_instance()
  end


  def jm_copyOf(this, p_original, p_newLength) when is_integer(p_newLength) do
    _ = this
    JR.call(this, :jm_copyOfType, [p_original, p_newLength, JR.class_name(p_original)])
  end


  def jm_copyOfType(this, p_original, p_newLength, p_newType) when is_integer(p_newLength) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_copy = JR.anew(p_newLength, nil)
        JR.arraycopy(p_original, 0, l_copy, 0, JR.call(JR.get(this, :mathUtil), :jm_min, [JR.alength(p_original), p_newLength]))
        throw({:jreturn, l_copy})
    end)
  end


  def jm_copyOfbyte(this, p_original, p_newLength) when is_integer(p_newLength) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_copy = JR.anew(p_newLength, 0, "B")
        JR.arraycopy(p_original, 0, l_copy, 0, JR.call(JR.get(this, :mathUtil), :jm_min, [JR.alength(p_original), p_newLength]))
        throw({:jreturn, l_copy})
    end)
  end


  def jm_copyOfshort(this, p_original, p_newLength) when is_integer(p_newLength) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_copy = JR.anew(p_newLength, 0, "S")
        JR.arraycopy(p_original, 0, l_copy, 0, JR.call(JR.get(this, :mathUtil), :jm_min, [JR.alength(p_original), p_newLength]))
        throw({:jreturn, l_copy})
    end)
  end


  def jm_copyOfint(this, p_original, p_newLength) when is_integer(p_newLength) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_copy = JR.anew(p_newLength, 0, "I")
        JR.arraycopy(p_original, 0, l_copy, 0, JR.call(JR.get(this, :mathUtil), :jm_min, [JR.alength(p_original), p_newLength]))
        throw({:jreturn, l_copy})
    end)
  end


  def jm_copyOflong(this, p_original, p_newLength) when is_integer(p_newLength) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_copy = JR.anew(p_newLength, 0, "J")
        JR.arraycopy(p_original, 0, l_copy, 0, JR.call(JR.get(this, :mathUtil), :jm_min, [JR.alength(p_original), p_newLength]))
        throw({:jreturn, l_copy})
    end)
  end


  def jm_copyOfchar(this, p_original, p_newLength) when is_integer(p_newLength) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_copy = JR.anew(p_newLength, 0, "C")
        JR.arraycopy(p_original, 0, l_copy, 0, JR.call(JR.get(this, :mathUtil), :jm_min, [JR.alength(p_original), p_newLength]))
        throw({:jreturn, l_copy})
    end)
  end


  def jm_copyOffloat(this, p_original, p_newLength) when is_integer(p_newLength) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_copy = JR.anew(p_newLength, 0.0, "F")
        JR.arraycopy(p_original, 0, l_copy, 0, JR.call(JR.get(this, :mathUtil), :jm_min, [JR.alength(p_original), p_newLength]))
        throw({:jreturn, l_copy})
    end)
  end


  def jm_copyOfdouble(this, p_original, p_newLength) when is_integer(p_newLength) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_copy = JR.anew(p_newLength, 0.0, "D")
        JR.arraycopy(p_original, 0, l_copy, 0, JR.call(JR.get(this, :mathUtil), :jm_min, [JR.alength(p_original), p_newLength]))
        throw({:jreturn, l_copy})
    end)
  end


  def jm_copyOfboolean(this, p_original, p_newLength) when is_integer(p_newLength) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_copy = JR.anew(p_newLength, false, "Z")
        JR.arraycopy(p_original, 0, l_copy, 0, JR.call(JR.get(this, :mathUtil), :jm_min, [JR.alength(p_original), p_newLength]))
        throw({:jreturn, l_copy})
    end)
  end


  def jm_reverse(this, p_intArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_length = JR.int32(JR.alength(p_intArray) - 1)
        JR.lset(f, :temp, 0)
        l_size = div(l_length, 2)
        (jloop_n68478 = fn jloop_n68478, l_index ->
          if (l_index <= l_size) do
            JR.lset(f, :temp, JR.aget(p_intArray, l_index))
            JR.aset(p_intArray, l_index, JR.aget(p_intArray, JR.int32(l_length - l_index)))
            JR.aset(p_intArray, JR.int32(l_length - l_index), JR.lget(f, :temp))
            jloop_n68478.(jloop_n68478, JR.int32(l_index + 1))
          end
        end
        jloop_n68478.(jloop_n68478, 0))
    end)
  end


  def jm_flip(this, p_intArray, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_length = JR.int32(p_height - 1)
        JR.lset(f, :temp, 0)
        JR.lset(f, :index, 0)
        JR.lset(f, :rowIndex, 0)
        (jloop_n68881 = fn jloop_n68881, l_y ->
          if (l_y <= div(l_length, 2)) do
            (jloop_n68889 = fn jloop_n68889, l_x ->
              if (l_x < p_width) do
                JR.lset(f, :rowIndex, (JR.int32((JR.int32(l_length - l_y)) * p_width)))
                JR.lset(f, :index, JR.int32(l_x + (JR.int32(l_y * p_width))))
                JR.lset(f, :temp, JR.aget(p_intArray, JR.lget(f, :index)))
                JR.aset(p_intArray, JR.lget(f, :index), JR.aget(p_intArray, JR.int32(JR.lget(f, :rowIndex) + l_x)))
                JR.aset(p_intArray, JR.int32(JR.lget(f, :rowIndex) + l_x), JR.lget(f, :temp))
                jloop_n68889.(jloop_n68889, JR.int32(l_x + 1))
              end
            end
            jloop_n68889.(jloop_n68889, 0))
            jloop_n68881.(jloop_n68881, JR.int32(l_y + 1))
          end
        end
        jloop_n68881.(jloop_n68881, 0))
    end)
  end


  def jm_toStringFromTwoDimensionaArray(this, p_twoDimensionalIntArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_commonSeps = CommonSeps.jm_getInstance()
        l_endIndex = JR.alength(p_twoDimensionalIntArray)
        l_endIndex2 = JR.alength(JR.aget(p_twoDimensionalIntArray, 0))
        (jloop_n69601 = fn jloop_n69601, l_index ->
          if (l_index < l_endIndex) do
            JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :BRACE_OPEN)])
            (jloop_n69648 = fn jloop_n69648, l_index2 ->
              if (l_index2 < l_endIndex2) do
                JR.call(l_stringBuffer, :jm_appendint, [JR.int32(JR.aget(JR.aget(p_twoDimensionalIntArray, l_index), l_index2))])
                JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA_SEP)])
                jloop_n69648.(jloop_n69648, JR.int32(l_index2 + 1))
              end
            end
            jloop_n69648.(jloop_n69648, 0))
            JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :BRACE_CLOSE)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
            jloop_n69601.(jloop_n69601, JR.int32(l_index + 1))
          end
        end
        jloop_n69601.(jloop_n69601, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_toStringFromObjectArray(this, p_objectArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_commonSeps = CommonSeps.jm_getInstance()
        (jloop_n70150 = fn jloop_n70150, l_index ->
          if (l_index < JR.alength(p_objectArray)) do
            JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.aget(p_objectArray, l_index)])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA_SEP)])
            jloop_n70150.(jloop_n70150, JR.int32(l_index + 1))
          end
        end
        jloop_n70150.(jloop_n70150, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_toStringFromByteArray(this, p_byteArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_commonSeps = CommonSeps.jm_getInstance()
        (jloop_n70530 = fn jloop_n70530, l_index ->
          if (l_index < JR.alength(p_byteArray)) do
            JR.call(l_stringBuffer, :jm_appendbyte, [JR.aget(p_byteArray, l_index)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA_SEP)])
            jloop_n70530.(jloop_n70530, JR.int32(l_index + 1))
          end
        end
        jloop_n70530.(jloop_n70530, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


