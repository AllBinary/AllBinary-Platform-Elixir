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

defmodule TouchScreenFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTouchScreenType), do: TouchScreenType
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(TouchScreenFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :touch, false)
    JR.put(this, :multiTouch, false)
    JR.put(this, :multiTouchDistinct, false)
    JR.put(this, :touchScreenType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        JR.rput(this, :touchScreenType, JR.get(TouchScreenTypesFactory.jm_getInstance(), :NOTOUCH))
    nil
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
        try do
            JR.call(this, :jm_setTouch, [true])
            JR.call(this, :jm_setMultiTouch, [false])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), TouchScreenFactory.jstatic_SINGLETON(), JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TouchScreenFactory.jstatic_SINGLETON()
  end


  def jm_setMultiTouch(this, p_multiTouch) when is_boolean(p_multiTouch) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :multiTouch, p_multiTouch)
    end)
  end


  def jm_isMultiTouch(this) do
    _ = this
    JR.get(this, :multiTouch)
  end


  def jm_setTouch(this, p_touch) when is_boolean(p_touch) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :touch, p_touch)
    end)
  end


  def jm_isTouch(this) do
    _ = this
    JR.get(this, :touch)
  end


  def jm_setMultiTouchDistinct(this, p_multiTouchDistinct) when is_boolean(p_multiTouchDistinct) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :multiTouchDistinct, p_multiTouchDistinct)
    end)
  end


  def jm_isMultiTouchDistinct(this) do
    _ = this
    JR.get(this, :multiTouchDistinct)
  end


  def jm_setTouchScreenType(this, p_touchScreenType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :touchScreenType, p_touchScreenType)
    end)
  end


  def jm_getTouchScreenType(this) do
    _ = this
    JR.get(this, :touchScreenType)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["TouchScreen: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isTouch, [])])
        JR.call(l_stringBuffer, :jm_append, [" MultiTouch: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isMultiTouch, [])])
        JR.call(l_stringBuffer, :jm_append, [" Distinct MultiTouch: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isMultiTouchDistinct, [])])
        JR.call(l_stringBuffer, :jm_append, [" TouchScreenType: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(this, :jm_getTouchScreenType, [])])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


