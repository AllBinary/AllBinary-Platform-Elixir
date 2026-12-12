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

defmodule CurrentlyPressedTouchButtonSingletonDebug do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: CurrentlyPressedTouchButtonSingleton
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_append), do: String
  def jparam_type(:jm_releaseAndFired), do: TouchButtonInput
  def jparam_type(:jm_releaseAndFired2), do: TouchButtonInput
  def jparam_type(:jm_releaseAndFiredAssociated), do: TouchButtonInput
  def jparam_type(:jm_pressedAndFired), do: TouchButtonInput
  def jparam_type(:jm_pressedAndNotFired), do: TouchButtonInput
  def jparam_type(:jm_remove), do: TouchButtonInput
  def jparam_type(:jm_add), do: TouchButtonInput
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> CurrentlyPressedTouchButtonSingletonDebug.jnew() end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :string, nil)
    JR.put(this, :listString, nil)
    JR.put(this, :appendText, nil)
    JR.put(this, :PRESSED_AND_FIRED, nil)
    JR.put(this, :PRESSED_AND_NOT_FIRED, nil)
    JR.put(this, :ASSOCIATED_RELEASED_AND_FIRED, nil)
    JR.put(this, :RELEASED_AND_FIRED, nil)
    JR.put(this, :RELEASED_AND_FIRED_2, nil)
    JR.put(this, :RELEASED_AND_NOT_FIRED, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :string, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :listString, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :appendText, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :PRESSED_AND_FIRED, "pressed & fired")
        JR.put(this, :PRESSED_AND_NOT_FIRED, "pressed in button but not fired")
        JR.put(this, :ASSOCIATED_RELEASED_AND_FIRED, "assoc. rel & fired")
        JR.put(this, :RELEASED_AND_FIRED, "rel & fired 1")
        JR.put(this, :RELEASED_AND_FIRED_2, "rel & fired 2")
        JR.put(this, :RELEASED_AND_NOT_FIRED, "rel & not fired")
    nil
  end

  def jinit(this) do
    CurrentlyPressedTouchButtonSingleton.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    CurrentlyPressedTouchButtonSingletonDebug.jstatic_instanceC()
  end


  def jm_appendTouchButtonInput(this, p_append, p_touchButtonInput) when (is_binary(p_append) or is_nil(p_append)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_touchButtonInput, :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [p_append])
        JR.put(this, :appendText, JR.call(l_stringBuffer, :jm_toString, []))
        JR.put(this, :string, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :listString)]), :jm_append, [JR.get(this, :appendText)]), :jm_toString, []))
    end)
  end

  def jm_appendTouchButtonInput(this, a1, a2), do: JR.scall(CurrentlyPressedTouchButtonSingleton, :jm_appendTouchButtonInput, [this, a1, a2])


  def jm_append(this, p_append) when (is_binary(p_append) or is_nil(p_append)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :appendText, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :appendText)]), :jm_append, [p_append]), :jm_toString, []))
        JR.put(this, :string, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :listString)]), :jm_append, [JR.get(this, :appendText)]), :jm_toString, []))
    end)
  end

  def jm_append(this, a1), do: JR.scall(CurrentlyPressedTouchButtonSingleton, :jm_append, [this, a1])


  def jm_clearLog(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :appendText, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [GPoint.jm_toStringStatic(p_x, p_y, 0)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_toString, []))
        JR.put(this, :string, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :listString)]), :jm_append, [JR.get(this, :appendText)]), :jm_toString, []))
    end)
  end

  def jm_clearLog(this, a1, a2), do: JR.scall(CurrentlyPressedTouchButtonSingleton, :jm_clearLog, [this, a1, a2])


  def jm_releaseAndNotFired(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_append, [JR.get(this, :RELEASED_AND_NOT_FIRED)])
    end)
  end


  def jm_releaseAndFired(this, p_touchButtonInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_appendTouchButtonInput, [JR.get(this, :RELEASED_AND_FIRED), p_touchButtonInput])
    end)
  end


  def jm_releaseAndFired2(this, p_touchButtonInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_appendTouchButtonInput, [JR.get(this, :RELEASED_AND_FIRED_2), p_touchButtonInput])
    end)
  end


  def jm_releaseAndFiredAssociated(this, p_touchButtonInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_appendTouchButtonInput, [JR.get(this, :ASSOCIATED_RELEASED_AND_FIRED), p_touchButtonInput])
    end)
  end


  def jm_pressedAndFired(this, p_touchButtonInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_appendTouchButtonInput, [JR.get(this, :PRESSED_AND_FIRED), p_touchButtonInput])
    end)
  end


  def jm_pressedAndNotFired(this, p_touchButtonInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_appendTouchButtonInput, [JR.get(this, :PRESSED_AND_NOT_FIRED), p_touchButtonInput])
    end)
  end


  def jm_removeAt(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_touchButtonInput = JR.scall(CurrentlyPressedTouchButtonSingleton, :jm_removeAt, [this, p_index])
        JR.put(this, :listString, JR.call(JR.get(this, :list), :jm_toString, []))
        JR.put(this, :string, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :listString)]), :jm_append, [JR.get(this, :appendText)]), :jm_toString, []))
        throw({:jreturn, l_touchButtonInput})
    end)
  end

  def jm_removeAt(this, a1), do: JR.scall(CurrentlyPressedTouchButtonSingleton, :jm_removeAt, [this, a1])


  def jm_remove(this, p_touchButtonInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_isRemoved = JR.scall(CurrentlyPressedTouchButtonSingleton, :jm_remove, [this, p_touchButtonInput])
        JR.put(this, :listString, JR.call(JR.get(this, :list), :jm_toString, []))
        JR.put(this, :string, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :listString)]), :jm_append, [JR.get(this, :appendText)]), :jm_toString, []))
        throw({:jreturn, l_isRemoved})
    end)
  end


  def jm_add(this, p_touchButtonInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(CurrentlyPressedTouchButtonSingleton, :jm_add, [this, p_touchButtonInput])
        JR.put(this, :listString, JR.call(JR.get(this, :list), :jm_toString, []))
        JR.put(this, :string, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :listString)]), :jm_append, [JR.get(this, :appendText)]), :jm_toString, []))
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.get(this, :string)
  end
end


