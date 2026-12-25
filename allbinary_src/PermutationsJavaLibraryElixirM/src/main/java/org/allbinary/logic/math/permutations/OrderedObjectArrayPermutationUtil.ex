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
# package org.allbinary.logic.math.permutations

defmodule OrderedObjectArrayPermutationUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OrderedObjectArrayPermutationUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :TOTAL_ITERATIONS_TABLE, nil)
    JR.put(this, :FINISHED, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TOTAL_ITERATIONS_TABLE, "Total Iterations: ")
        JR.rput(this, :FINISHED, "\nFINISHED")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    OrderedObjectArrayPermutationUtil.jstatic_instance()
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
        nil
    end)
  end


  def jm_getNext(this, p_data) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_length = JR.alength(p_data)
        JR.lset(f, :i, JR.int32(l_length - 1))
        l_tsUtil = TsUtil.jm_getInstance()
        JR.jwhile(fn -> (JR.call(l_tsUtil, :jm_hashCode, [JR.aget(p_data, JR.int32(JR.lget(f, :i) - 1))]) >= JR.call(l_tsUtil, :jm_hashCode, [JR.aget(p_data, JR.lget(f, :i))])) end, fn ->
            JR.lset(f, :i, JR.int32(JR.lget(f, :i) - 1))
        end)
        JR.lset(f, :j, l_length)
        JR.jwhile(fn -> (JR.call(l_tsUtil, :jm_hashCode, [JR.aget(p_data, JR.int32(JR.lget(f, :j) - 1))]) <= JR.call(l_tsUtil, :jm_hashCode, [JR.aget(p_data, JR.int32(JR.lget(f, :i) - 1))])) end, fn ->
            JR.lset(f, :j, JR.int32(JR.lget(f, :j) - 1))
        end)
        JR.call(this, :jm_swap, [p_data, JR.int32(JR.lget(f, :i) - 1), JR.int32(JR.lget(f, :j) - 1)])
        JR.lpostinc(f, :i, 1, :int32)
        JR.lset(f, :j, l_length)
        JR.jwhile(fn -> (JR.lget(f, :i) < JR.lget(f, :j)) end, fn ->
            JR.call(this, :jm_swap, [p_data, JR.int32(JR.lget(f, :i) - 1), JR.int32(JR.lget(f, :j) - 1)])
            JR.lpostinc(f, :i, 1, :int32)
            JR.lpostinc(f, :j, -1, :int32)
        end)
    end)
  end


  def jm_swap(this, p_data, p_a, p_b) when is_integer(p_a) and is_integer(p_b) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_temp = JR.aget(p_data, p_a)
        JR.aset(p_data, p_a, JR.aget(p_data, p_b))
        JR.aset(p_data, p_b, l_temp)
    end)
  end


  def jm_factorial(this, p_dataLength) when is_integer(p_dataLength) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :temp, 1)
        if (p_dataLength > 1) do
            (jloop_n68103 = fn jloop_n68103, l_i ->
              if (l_i <= p_dataLength) do
                JR.lset(f, :temp, JR.int64(JR.lget(f, :temp) * l_i))
                jloop_n68103.(jloop_n68103, JR.int32(l_i + 1))
              end
            end
            jloop_n68103.(jloop_n68103, 1))
        end
        throw({:jreturn, JR.lget(f, :temp)})
    end)
  end


  def jm_generate(this, p_data, p_visitor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_iterations = JR.call(this, :jm_factorial, [JR.alength(p_data)])
        IO.write(JR.str(JR.get(this, :TOTAL_ITERATIONS_TABLE)))
        IO.puts(JR.str(l_iterations))
        JR.lset(f, :count, 0)
        JR.jfor(fn -> (JR.lget(f, :count) < JR.int64(l_iterations - 1)) end, fn -> JR.lpostinc(f, :count, 1, :int64) end, fn ->
            JR.call(this, :jm_getNext, [p_data])
            JR.call(p_visitor, :jm_visit, [this])
        end)
        IO.puts(JR.str(JR.get(this, :FINISHED)))
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_TOTAL = 7
        l_data = JR.anew(l_TOTAL, nil)
        (jloop_n68745 = fn jloop_n68745, l_i ->
          if (l_i < l_TOTAL) do
            JR.aset(l_data, l_i, ComparableObject.jnew())
            jloop_n68745.(jloop_n68745, JR.int32(l_i + 1))
          end
        end
        jloop_n68745.(jloop_n68745, 0))
        Arrays.jm_sort(l_data)
        l_permutationVisitor = ObjectPermutationVisitor.jnew(l_data)
        l_ORIGINAL_DATA_LABEL = "Original Data: "
        IO.write(JR.str(l_ORIGINAL_DATA_LABEL))
        JR.call(l_permutationVisitor, :jm_visit, [l_data])
        JR.call(OrderedObjectArrayPermutationUtil.jm_getInstance(), :jm_generate, [l_data, l_permutationVisitor])
    end)
  end
end


