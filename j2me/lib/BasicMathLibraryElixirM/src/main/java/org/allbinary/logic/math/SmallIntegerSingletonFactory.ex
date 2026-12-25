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
# package org.allbinary.logic.math

defmodule SmallIntegerSingletonFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SmallIntegerSingletonFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NEGATIVE_MAX, 0)
    JR.put(this, :POSITIVE_MAX, 0)
    JR.put(this, :INTEGER_ARRAY, nil)
    JR.put(this, :STRING_ARRAY, nil)
    JR.put(this, :MIN, 0)
    JR.put(this, :lastMin, 0)
    JR.put(this, :lastNegativeMin, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :NEGATIVE_MAX, 500)
        JR.put(this, :POSITIVE_MAX, JR.int32(0x2D1))
        JR.rput(this, :INTEGER_ARRAY, JR.anew(JR.int32(JR.get(this, :NEGATIVE_MAX) + JR.get(this, :POSITIVE_MAX)), nil))
        JR.rput(this, :STRING_ARRAY, JR.anew(JR.int32(JR.get(this, :NEGATIVE_MAX) + JR.get(this, :POSITIVE_MAX)), nil))
        JR.put(this, :MIN, 0)
        JR.put(this, :lastMin, 0)
        JR.put(this, :lastNegativeMin, 0)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SmallIntegerSingletonFactory.jstatic_instance()
  end


  def jm_getMin(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_minAllowed = __MODULE__.jm_getMinAllowed(this)
        if (JR.get(this, :MIN) <= l_minAllowed) do
            if J2MEUtil.jm_isJ2ME() do
                nil
            else
                if AndroidUtil.jm_isAndroid() do
                JR.lset(f, :logUtil, LogUtil.jm_getInstance())
                JR.call(JR.lget(f, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Android InputFactory was initialized before GameMidlet: "]), :jm_appendint, [JR.get(this, :MIN)]), :jm_toString, []), this, "getMin"])
                JR.call(this, :jm_initWithRange, [JR.int32(0x291), 6])
            else
                JR.lset(f, :logUtil, LogUtil.jm_getInstance())
                JR.call(JR.lget(f, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: "]), :jm_appendint, [JR.get(this, :MIN)]), :jm_toString, []), this, "getMin"])
                JR.call(this, :jm_initWithRange, [JR.int32(0x2D0), 6])
            end
            end
        end
        if (JR.get(this, :MIN) <= l_minAllowed) do
            JR.lset(f, :logUtil, LogUtil.jm_getInstance())
            JR.call(JR.lget(f, :logUtil), :jm_put, ["This means you loaded the InputFactory before determining the platform input size requirements.", this, "getMin", JR.exception("Exception", "")])
        end
        throw({:jreturn, JR.get(this, :MIN)})
    end)
  end


  def jm_getMinAllowed(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if J2MEUtil.jm_isJ2ME() do
            throw({:jreturn, 0})
        else
            if AndroidUtil.jm_isAndroid() do
                throw({:jreturn, JR.int32(0x101)})
            else
                throw({:jreturn, 23})
            end
        end
    end)
  end


  def jm_initWithRange(this, p_value, p_negativeValue) when is_integer(p_value) and is_integer(p_negativeValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n68481 = fn jloop_n68481, l_index ->
          if (l_index >= JR.get(this, :lastMin)) do
            JR.aset(JR.get(this, :INTEGER_ARRAY), JR.int32(l_index + JR.get(this, :NEGATIVE_MAX)), l_index)
            jloop_n68481.(jloop_n68481, JR.int32(l_index - 1))
          end
        end
        jloop_n68481.(jloop_n68481, JR.int32(p_value - 1)))
        (jloop_n68642 = fn jloop_n68642, l_index ->
          if (l_index >= JR.get(this, :lastNegativeMin)) do
            JR.aset(JR.get(this, :INTEGER_ARRAY), l_index, JR.int32(-l_index))
            jloop_n68642.(jloop_n68642, JR.int32(l_index - 1))
          end
        end
        jloop_n68642.(jloop_n68642, JR.int32(p_negativeValue - 1)))
        if (JR.get(this, :lastMin) < p_value) do
            JR.put(this, :lastMin, p_value)
            JR.put(this, :MIN, p_value)
        end
        if (JR.get(this, :lastNegativeMin) < p_negativeValue) do
            JR.put(this, :lastNegativeMin, p_negativeValue)
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :lastMin) < JR.get(this, :POSITIVE_MAX)) || (JR.get(this, :lastNegativeMin) < JR.get(this, :NEGATIVE_MAX))) do
            (jloop_n69067 = fn jloop_n69067, l_index ->
              if (l_index >= JR.get(this, :lastMin)) do
                JR.aset(JR.get(this, :INTEGER_ARRAY), JR.int32(l_index + JR.get(this, :NEGATIVE_MAX)), l_index)
                jloop_n69067.(jloop_n69067, JR.int32(l_index - 1))
              end
            end
            jloop_n69067.(jloop_n69067, JR.int32(JR.get(this, :POSITIVE_MAX) - 1)))
            (jloop_n69231 = fn jloop_n69231, l_index ->
              if (l_index >= JR.get(this, :lastNegativeMin)) do
                JR.aset(JR.get(this, :INTEGER_ARRAY), l_index, JR.int32(-l_index))
                jloop_n69231.(jloop_n69231, JR.int32(l_index - 1))
              end
            end
            jloop_n69231.(jloop_n69231, JR.int32(JR.get(this, :NEGATIVE_MAX) - 1)))
            JR.put(this, :lastMin, JR.get(this, :POSITIVE_MAX))
            JR.put(this, :MIN, JR.get(this, :lastMin))
            JR.put(this, :lastNegativeMin, JR.get(this, :NEGATIVE_MAX))
        end
    end)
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
        JR.call(this, :jm_initWithRange, [23, 0])
    end)
  end


  def jm_getAt(this, p_index) when is_integer(p_index) do
    _ = this
    JR.aget(JR.get(this, :INTEGER_ARRAY), JR.int32(p_index + JR.get(this, :NEGATIVE_MAX)))
  end


  def jm_getAtNoThrow(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.int32(p_index + JR.get(this, :NEGATIVE_MAX)) > JR.int32(JR.alength(JR.get(this, :INTEGER_ARRAY)) - 1)) do
            throw({:jreturn, JR.aget(JR.get(this, :INTEGER_ARRAY), JR.int32(-1 + JR.get(this, :NEGATIVE_MAX)))})
        end
        throw({:jreturn, JR.aget(JR.get(this, :INTEGER_ARRAY), JR.int32(p_index + JR.get(this, :NEGATIVE_MAX)))})
    end)
  end


  def jm_createInstance(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :integer, JR.call(this, :jm_getAt, [p_index]))
        if (JR.lget(f, :integer) == nil) do
            JR.lset(f, :integer, p_index)
        end
        throw({:jreturn, JR.lget(f, :integer)})
    end)
  end


  def jm_getString(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_i = JR.int32(p_index + JR.get(this, :NEGATIVE_MAX))
        if (JR.aget(JR.get(this, :STRING_ARRAY), l_i) == nil) do
            JR.aset(JR.get(this, :STRING_ARRAY), l_i, JR.call(JR.aget(JR.get(this, :INTEGER_ARRAY), l_i), :jm_toString, []))
        end
        throw({:jreturn, JR.aget(JR.get(this, :STRING_ARRAY), l_i)})
    end)
  end
end


