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
# package org.allbinary.input.motion.button

defmodule CancelTouchButtonInputFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getCancel), do: TouchButtonInput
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
    JR.put(this, :cancelInputArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :cancelInputArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (CancelTouchButtonInputFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            CancelTouchButtonInputFactory.jstatic_set_instance(CancelTouchButtonInputFactory.jnew())
        end
        throw({:jreturn, CancelTouchButtonInputFactory.jstatic_instance()})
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
        l_basicTouchInputFactory = BasicTouchInputFactory.jm_getInstance()
        (jloop_n67626 = fn jloop_n67626, l_index ->
          if (l_index >= 0) do
            JR.aset(JR.get(this, :cancelInputArray), l_index, JR.get(l_basicTouchInputFactory, :NONE))
            jloop_n67626.(jloop_n67626, JR.int32(l_index - 1))
          end
        end
        jloop_n67626.(jloop_n67626, JR.int32(JR.alength(JR.get(this, :cancelInputArray)) - 1)))
        JR.aset(JR.get(this, :cancelInputArray), JR.call(JR.get(l_basicTouchInputFactory, :UP), :jm_getSourceId, []), JR.get(l_basicTouchInputFactory, :DOWN))
        JR.aset(JR.get(this, :cancelInputArray), JR.call(JR.get(l_basicTouchInputFactory, :DOWN), :jm_getSourceId, []), JR.get(l_basicTouchInputFactory, :UP))
        JR.aset(JR.get(this, :cancelInputArray), JR.call(JR.get(l_basicTouchInputFactory, :LEFT), :jm_getSourceId, []), JR.get(l_basicTouchInputFactory, :RIGHT))
        JR.aset(JR.get(this, :cancelInputArray), JR.call(JR.get(l_basicTouchInputFactory, :RIGHT), :jm_getSourceId, []), JR.get(l_basicTouchInputFactory, :LEFT))
    end)
  end


  def jm_getCancel(this, p_touchButtonInput) do
    _ = this
    JR.aget(JR.get(this, :cancelInputArray), JR.call(p_touchButtonInput, :jm_getSourceId, []))
  end
end


