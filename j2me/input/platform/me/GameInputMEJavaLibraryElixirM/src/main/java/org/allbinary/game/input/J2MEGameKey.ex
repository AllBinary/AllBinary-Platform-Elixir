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

defmodule J2MEGameKey do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JavaInput
  def jstatic_method?(:jm_getString, 1), do: true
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


  def jnew(p_key, p_keyName) when is_integer(p_key) and (is_binary(p_keyName) or is_nil(p_keyName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_key, p_keyName)
    this
  end

  def jinit(this, p_key, p_keyName) when is_integer(p_key) and (is_binary(p_keyName) or is_nil(p_keyName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JavaInput.jinit(this, p_key, p_keyName)
        J2MEGameKey.jinitfields(this)
        l_id = JR.call(this, :jm_getId, [])
        if (l_id >= 0) do
            l_inputFactory = InputFactory.jm_getInstance()
            JR.call(l_inputFactory, :jm_add, [l_id, this])
        end
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["J2MEGameKey: "]), :jm_append, [JR.scall(JavaInput, :jm_toString, [this])]), :jm_toString, [])})
    end)
  end


  def jm_getString(p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = nil
        l_input = JR.call(InputFactory.jm_getInstance(), :jm_getInstanceById, [p_keyCode])
        if (l_input != nil) do
            throw({:jreturn, JR.call(l_input, :jm_getName, [])})
        else
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
        end
    end)
  end

  def jm_getString(a1), do: JR.scall(JavaInput, :jm_getString, [a1])
end


