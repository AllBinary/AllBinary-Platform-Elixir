# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations

defmodule ObjectPermutationVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Visitor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :data, nil)
    JR.put(this, :stringBuilder, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :stringBuilder, StringMaker.jnew())
    nil
  end


  def jnew(p_data) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_data)
    this
  end

  def jinit(this, p_data) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Visitor.jinit(this)
      jinitfields(this)
        JR.rput(this, :data, p_data)
    end)
  end


  def jm_visit(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :stringBuilder), :jm_delete, [0, JR.call(JR.get(this, :stringBuilder), :jm_length, [])])
        JR.call(this, :jm_print, [JR.get(this, :data), JR.get(this, :stringBuilder)])
        throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)})
    end)
  end


  def jm_print(this, p_data) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuilder = StringMaker.jnew()
        JR.call(this, :jm_print, [p_data, l_stringBuilder])
    end)
  end


  def jm_print(this, p_data, p_stringBuilder) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_tsUtil = TsUtil.jm_getInstance()
        l_size = JR.alength(p_data)
        (jloop_n67592 = fn jloop_n67592, l_i ->
          if (l_i < l_size) do
            JR.call(p_stringBuilder, :jm_appendint, [JR.call(l_tsUtil, :jm_hashCode, [JR.aget(p_data, l_i)])])
            JR.call(p_stringBuilder, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
            jloop_n67592.(jloop_n67592, JR.int32(l_i + 1))
          end
        end
        jloop_n67592.(jloop_n67592, 0))
        IO.puts(JR.str(JR.call(p_stringBuilder, :jm_toString, [])))
    end)
  end
end


