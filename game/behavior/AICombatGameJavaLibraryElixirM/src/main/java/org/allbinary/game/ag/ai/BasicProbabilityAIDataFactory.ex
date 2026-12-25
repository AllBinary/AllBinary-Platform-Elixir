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
# package org.allbinary.game.ag.ai

defmodule BasicProbabilityAIDataFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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


  def jm_getInstance(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_likelyhoodIntegerArray = JR.anew_of(JR.add(MidpCanvas.jstatic_KEY_NUM9(), 1), fn -> JR.anew(2, nil) end)
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_UP()), 0, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_UP()), 1, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_DOWN()), 0, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_DOWN()), 1, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [14]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_LEFT()), 0, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [14]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_LEFT()), 1, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [18]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_RIGHT()), 0, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [18]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_RIGHT()), 1, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [22]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_KEY_NUM7()), 0, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [22]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_KEY_NUM7()), 1, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [26]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_KEY_NUM9()), 0, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [26]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_KEY_NUM9()), 1, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [30]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_KEY_NUM1()), 0, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [30]))
        JR.aset(JR.aget(l_likelyhoodIntegerArray, MidpCanvas.jstatic_KEY_NUM1()), 1, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [40]))
        l_repeatLikelyhoodIntegerArray = JR.anew(JR.add(MidpCanvas.jstatic_KEY_NUM9(), 1), nil)
        JR.aset(l_repeatLikelyhoodIntegerArray, MidpCanvas.jstatic_UP(), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]))
        JR.aset(l_repeatLikelyhoodIntegerArray, MidpCanvas.jstatic_DOWN(), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]))
        JR.aset(l_repeatLikelyhoodIntegerArray, MidpCanvas.jstatic_LEFT(), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]))
        JR.aset(l_repeatLikelyhoodIntegerArray, MidpCanvas.jstatic_RIGHT(), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]))
        JR.aset(l_repeatLikelyhoodIntegerArray, MidpCanvas.jstatic_KEY_NUM7(), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]))
        JR.aset(l_repeatLikelyhoodIntegerArray, MidpCanvas.jstatic_KEY_NUM9(), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]))
        JR.aset(l_repeatLikelyhoodIntegerArray, MidpCanvas.jstatic_KEY_NUM1(), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10]))
        l_inputProbability = InputProbability.jnew(l_likelyhoodIntegerArray, l_repeatLikelyhoodIntegerArray, 42, NoTimeDelayHelper.jstatic_SINGLETON())
        throw({:jreturn, JR.call(l_inputProbability, :jm_toHashtable, [])})
    end)
  end
end


