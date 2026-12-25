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
# package org.allbinary.game.input

defmodule InputFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :KEY_CODE_LABEL, nil)
    JR.put(this, :DEVICE_ID_LABEL, nil)
    JR.put(this, :MAX, 0)
    JR.put(this, :inputIntegerArray, nil)
    JR.put(this, :NO_INPUT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :KEY_CODE_LABEL, "KeyCode: ")
        JR.rput(this, :DEVICE_ID_LABEL, "DeviceId: ")
        JR.put(this, :MAX, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getMin, []))
        JR.rput(this, :inputIntegerArray, JR.anew(JR.get(this, :MAX), nil))
        JR.rput(this, :NO_INPUT, JavaInput.jnew(0, JR.get(JR.get(this, :commonStrings), :UNKNOWN)))
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (InputFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            InputFactory.jstatic_set_instance(InputFactory.jnew())
        end
        throw({:jreturn, InputFactory.jstatic_instance()})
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
        l_size = JR.alength(JR.get(this, :inputIntegerArray))
        (jloop_n68531 = fn jloop_n68531, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :inputIntegerArray), l_index, JR.get(this, :NO_INPUT))
            jloop_n68531.(jloop_n68531, JR.int32(l_index + 1))
          end
        end
        jloop_n68531.(jloop_n68531, 0))
    end)
  end


  def jm_add(this, p_id, p_input) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :inputIntegerArray), p_id, p_input)
    end)
  end


  def jm_getInstanceById(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :id, p_id)
        if (JR.lget(f, :id) < 0) do
            JR.lset(f, :id, JR.int32(-JR.lget(f, :id)))
        end
        if (JR.lget(f, :id) > JR.alength(JR.get(this, :inputIntegerArray))) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Warning id: "]), :jm_appendint, [JR.lget(f, :id)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
            throw({:jreturn, JR.get(this, :NO_INPUT)})
        end
        throw({:jreturn, JR.aget(JR.get(this, :inputIntegerArray), JR.lget(f, :id))})
    end)
  end
end


