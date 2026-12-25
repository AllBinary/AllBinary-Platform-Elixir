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

defmodule GameKey do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JavaInput
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_GAME_KEY(), do: JR.static_get(__MODULE__, :NULL_GAME_KEY, fn -> nil end)
  def jstatic_set_NULL_GAME_KEY(value), do: JR.static_put(__MODULE__, :NULL_GAME_KEY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GAME_KEY, fn -> jstatic_set_NULL_GAME_KEY(GameKey.jnew(-1, JR.get(StringUtil.jm_getInstance(), :NULL_STRING))) end)
    end)
    nil
  end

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


  def jnew(p_key, p_name) when is_integer(p_key) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_key, p_name)
    this
  end

  def jinit(this, p_key, p_name) when is_integer(p_key) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JavaInput.jinit(this, p_key, p_name)
        GameKey.jinitfields(this)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["GameKey "]), :jm_append, [JR.scall(JavaInput, :jm_toString, [this])]), :jm_toString, [])})
    end)
  end
end


