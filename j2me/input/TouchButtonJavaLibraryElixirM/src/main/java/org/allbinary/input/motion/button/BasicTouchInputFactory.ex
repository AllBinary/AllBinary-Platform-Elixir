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

defmodule BasicTouchInputFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: InputToGameKeyMapping
  def jparam_type(:jm_updateAll), do: InputToGameKeyMapping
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
    JR.put(this, :lockObject, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :SPECIAL_BUTTON_SEVEN_TESTING_ONLY, nil)
    JR.put(this, :SPECIAL_BUTTON_EIGHT_TESTING_ONLY, nil)
    JR.put(this, :SPECIAL_BUTTON_SIX, nil)
    JR.put(this, :SPECIAL_BUTTON_FIVE, nil)
    JR.put(this, :SPECIAL_BUTTON_FOUR, nil)
    JR.put(this, :SPECIAL_BUTTON_THREE, nil)
    JR.put(this, :SPECIAL_BUTTON_TWO, nil)
    JR.put(this, :SPECIAL_BUTTON_ONE, nil)
    JR.put(this, :UP, nil)
    JR.put(this, :LEFT, nil)
    JR.put(this, :RIGHT, nil)
    JR.put(this, :DOWN, nil)
    JR.put(this, :NONE, nil)
    JR.put(this, :initialized, false)
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
        JR.put(this, :initialized, false)
        JR.rput(this, :list, BasicArrayListD.jnew())
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (BasicTouchInputFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            BasicTouchInputFactory.jstatic_set_instance(BasicTouchInputFactory.jnew())
        end
        throw({:jreturn, BasicTouchInputFactory.jstatic_instance()})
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
        l_MAX = JR.get(InputFactory.jm_getInstance(), :MAX)
        JR.rput(this, :SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonInput.jnew(JR.int32(l_MAX - 41), "Button 7 - Testing Only May Cross Over Key Values"))
        JR.rput(this, :SPECIAL_BUTTON_EIGHT_TESTING_ONLY, TouchButtonInput.jnew(JR.int32(l_MAX - 42), "Button 8 - Testing Only May Cross Over Key Values"))
        JR.rput(this, :SPECIAL_BUTTON_SIX, TouchButtonInput.jnew(JR.int32(l_MAX - 30), "Button 6"))
        JR.rput(this, :SPECIAL_BUTTON_FIVE, TouchButtonInput.jnew(JR.int32(l_MAX - 31), "Button 5"))
        JR.rput(this, :SPECIAL_BUTTON_FOUR, TouchButtonInput.jnew(JR.int32(l_MAX - 32), "Button 4"))
        JR.rput(this, :SPECIAL_BUTTON_THREE, TouchButtonInput.jnew(JR.int32(l_MAX - 33), "Button 3"))
        JR.rput(this, :SPECIAL_BUTTON_TWO, TouchButtonInput.jnew(JR.int32(l_MAX - 34), "Button 2"))
        JR.rput(this, :SPECIAL_BUTTON_ONE, TouchButtonInput.jnew(JR.int32(l_MAX - 35), "Button 1"))
        JR.rput(this, :UP, TouchButtonInput.jnew(JR.int32(l_MAX - 36), "Up Button"))
        JR.rput(this, :LEFT, TouchButtonInput.jnew(JR.int32(l_MAX - 37), "Left Button"))
        JR.rput(this, :RIGHT, TouchButtonInput.jnew(JR.int32(l_MAX - 38), "Right Button"))
        JR.rput(this, :DOWN, TouchButtonInput.jnew(JR.int32(l_MAX - 39), "Down Button"))
        JR.rput(this, :NONE, TouchButtonInput.jnew(JR.int32(l_MAX - 40), "No Button"))
    end)
  end


  def jm_init(this, p_inputToGameKeyMapping) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if !JR.get(this, :initialized) do
                JR.put(this, :initialized, true)
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :UP)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :LEFT)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :RIGHT)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :DOWN)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :SPECIAL_BUTTON_TWO)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :SPECIAL_BUTTON_FOUR)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :SPECIAL_BUTTON_THREE)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :SPECIAL_BUTTON_ONE)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :SPECIAL_BUTTON_FIVE)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :SPECIAL_BUTTON_SIX)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :SPECIAL_BUTTON_SIX)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :SPECIAL_BUTTON_SEVEN_TESTING_ONLY)])
                JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :SPECIAL_BUTTON_EIGHT_TESTING_ONLY)])
                JR.call(this, :jm_updateAllFromList, [JR.get(this, :list), p_inputToGameKeyMapping])
            end
        end)
    end)
  end


  def jm_updateAll(this, p_inputToGameKeyMapping) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_updateAllFromList, [JR.get(this, :list), p_inputToGameKeyMapping])
    end)
  end


  def jm_updateAllFromList(this, p_list, p_inputToGameKeyMapping) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_appendint, [JR.call(p_list, :jm_size, [])]), :jm_toString, []), this, "updateAll"])
        JR.lset(f, :touchButtonInput, nil)
        (jloop_n71759 = fn jloop_n71759, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :touchButtonInput, JR.aget(JR.get(p_list, :objectArray), l_index))
            JR.call(JR.lget(f, :touchButtonInput), :jm_update, [p_inputToGameKeyMapping])
            jloop_n71759.(jloop_n71759, JR.int32(l_index - 1))
          end
        end
        jloop_n71759.(jloop_n71759, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
    end)
  end


  def jm_getList(this) do
    _ = this
    JR.get(this, :list)
  end
end


