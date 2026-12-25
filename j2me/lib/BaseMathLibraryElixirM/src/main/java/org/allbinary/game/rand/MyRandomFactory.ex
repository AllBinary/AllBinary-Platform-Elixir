#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.rand

#Do not use in client code for money related things.
defmodule MyRandomFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(MyRandomFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :mathUtil, nil)
    JR.put(this, :rand, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :mathUtil, MathUtil.jm_getInstance())
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    MyRandomFactory.jstatic_instance()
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
        JR.rput(this, :rand, J.Random.jnew(:os.system_time(:millisecond)))
    end)
  end


  def jm_setSeed(this, p_seed) when is_integer(p_seed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rand, J.Random.jnew(p_seed))
    end)
  end


  def jm_getNextInt(this, p_range) when is_integer(p_range) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_div = JR.int32((JR.idiv(J.Integer.jstatic_MAX_VALUE(), p_range)) + 1)
        throw({:jreturn, (JR.idiv(JR.call(JR.get(this, :rand), :jm_nextInt, []), l_div))})
    end)
  end


  def jm_getAbsoluteNextInt(this, p_range) when is_integer(p_range) do
    _ = this
    JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.call(this, :jm_getNextInt, [p_range])])
  end


  def jm_getAbsoluteNextIntAllowZero(this, p_range) when is_integer(p_range) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_range == 0) do
            throw({:jreturn, 0})
        else
            throw({:jreturn, JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.call(this, :jm_getNextInt, [p_range])])})
        end
    end)
  end


  def jm_shuffle(this, p_intArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_shuffleTotal, [p_intArray, JR.int32(JR.alength(p_intArray) * 7)])
    end)
  end


  def jm_shuffleTotal(this, p_intArray, p_shuffleTotal) when is_integer(p_shuffleTotal) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.alength(p_intArray)
        JR.lset(f, :randomIndex, 0)
        JR.lset(f, :randomIndex2, 0)
        JR.lset(f, :value, 0)
        (jloop_n68052 = fn jloop_n68052, l_index ->
          if (l_index < p_shuffleTotal) do
            JR.lset(f, :randomIndex, JR.call(this, :jm_getAbsoluteNextIntAllowZero, [l_size]))
            JR.lset(f, :randomIndex2, JR.call(this, :jm_getAbsoluteNextIntAllowZero, [l_size]))
            JR.lset(f, :value, JR.aget(p_intArray, JR.lget(f, :randomIndex)))
            JR.aset(p_intArray, JR.lget(f, :randomIndex), JR.aget(p_intArray, JR.lget(f, :randomIndex2)))
            JR.aset(p_intArray, JR.lget(f, :randomIndex2), JR.lget(f, :value))
            jloop_n68052.(jloop_n68052, JR.int32(l_index + 1))
          end
        end
        jloop_n68052.(jloop_n68052, 0))
    end)
  end


  def jm_shuffle2(this, p_intArray, p_intArray2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_shuffle2Total, [p_intArray, p_intArray2, JR.int32(JR.alength(p_intArray) * 7)])
    end)
  end


  def jm_shuffle2Total(this, p_intArray, p_intArray2, p_shuffleTotal) when is_integer(p_shuffleTotal) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.alength(p_intArray)
        JR.lset(f, :randomIndex, 0)
        JR.lset(f, :randomIndex2, 0)
        JR.lset(f, :value, 0)
        JR.lset(f, :value2, 0)
        (jloop_n68697 = fn jloop_n68697, l_index ->
          if (l_index < p_shuffleTotal) do
            JR.lset(f, :randomIndex, JR.call(this, :jm_getAbsoluteNextIntAllowZero, [l_size]))
            JR.lset(f, :randomIndex2, JR.call(this, :jm_getAbsoluteNextIntAllowZero, [l_size]))
            JR.lset(f, :value, JR.aget(p_intArray, JR.lget(f, :randomIndex)))
            JR.lset(f, :value2, JR.aget(p_intArray2, JR.lget(f, :randomIndex)))
            JR.aset(p_intArray, JR.lget(f, :randomIndex), JR.aget(p_intArray, JR.lget(f, :randomIndex2)))
            JR.aset(p_intArray, JR.lget(f, :randomIndex2), JR.lget(f, :value))
            JR.aset(p_intArray2, JR.lget(f, :randomIndex), JR.aget(p_intArray2, JR.lget(f, :randomIndex2)))
            JR.aset(p_intArray2, JR.lget(f, :randomIndex2), JR.lget(f, :value2))
            jloop_n68697.(jloop_n68697, JR.int32(l_index + 1))
          end
        end
        jloop_n68697.(jloop_n68697, 0))
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_randomFactory = MyRandomFactory.jm_getInstance()
        l_stringBuilder = StringMaker.jnew()
        l_commonSeps = CommonSeps.jm_getInstance()
        l_size2 = 100
        (jloop_n69384 = fn jloop_n69384, l_index ->
          if (l_index < l_size2) do
            JR.call(JR.call(l_stringBuilder, :jm_appendint, [JR.call(l_randomFactory, :jm_getAbsoluteNextInt, [3])]), :jm_append, [JR.get(l_commonSeps, :COMMA)])
            jloop_n69384.(jloop_n69384, JR.int32(l_index + 1))
          end
        end
        jloop_n69384.(jloop_n69384, 0))
        IO.puts(JR.str(JR.call(l_stringBuilder, :jm_toString, [])))
        JR.call(l_stringBuilder, :jm_delete, [0, JR.call(l_stringBuilder, :jm_length, [])])
        l_intArray = JR.anew(52, 0, "I")
        l_intArray2 = JR.anew(52, 0, "I")
        l_size = JR.alength(l_intArray)
        (jloop_n69775 = fn jloop_n69775, l_index ->
          if (l_index < l_size) do
            JR.aset(l_intArray, l_index, l_index)
            JR.aset(l_intArray2, l_index, l_index)
            jloop_n69775.(jloop_n69775, JR.int32(l_index + 1))
          end
        end
        jloop_n69775.(jloop_n69775, 0))
        JR.call(l_randomFactory, :jm_shuffle2, [l_intArray, l_intArray2])
        (jloop_n69962 = fn jloop_n69962, l_index ->
          if (l_index < l_size) do
            JR.call(JR.call(l_stringBuilder, :jm_appendint, [JR.aget(l_intArray, l_index)]), :jm_append, [JR.get(l_commonSeps, :COMMA)])
            jloop_n69962.(jloop_n69962, JR.int32(l_index + 1))
          end
        end
        jloop_n69962.(jloop_n69962, 0))
        IO.puts(JR.str(JR.call(l_stringBuilder, :jm_toString, [])))
        JR.call(l_stringBuilder, :jm_delete, [0, JR.call(l_stringBuilder, :jm_length, [])])
        (jloop_n70196 = fn jloop_n70196, l_index ->
          if (l_index < l_size) do
            JR.call(JR.call(l_stringBuilder, :jm_appendint, [JR.aget(l_intArray2, l_index)]), :jm_append, [JR.get(l_commonSeps, :COMMA)])
            jloop_n70196.(jloop_n70196, JR.int32(l_index + 1))
          end
        end
        jloop_n70196.(jloop_n70196, 0))
        IO.puts(JR.str(JR.call(l_stringBuilder, :jm_toString, [])))
        JR.lset(f, :found, false)
        (jloop_n70414 = fn jloop_n70414, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :found, false)
            (jloop_n70443 = fn jloop_n70443, l_index2 ->
              if (l_index2 < l_size) do
                if (JR.aget(l_intArray, l_index2) == l_index) do
                    JR.lset(f, :found, true)
                end
                jloop_n70443.(jloop_n70443, JR.int32(l_index2 + 1))
              end
            end
            jloop_n70443.(jloop_n70443, 0))
            if !JR.lget(f, :found) do
                throw({:jexception, JR.exception("RuntimeException", "")})
            end
            jloop_n70414.(jloop_n70414, JR.int32(l_index + 1))
          end
        end
        jloop_n70414.(jloop_n70414, 0))
    end)
  end
end


