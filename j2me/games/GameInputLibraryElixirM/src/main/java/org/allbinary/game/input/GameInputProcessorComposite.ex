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

defmodule GameInputProcessorComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PlayerGameInput
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :gameInputProcessorInterface, nil)
    JR.put(this, :NAME_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :NAME_LABEL, " GameInputProcessorInterface: ")
    nil
  end


  def jnew(p_name, p_gameInputProcessorInterface) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_gameInputProcessorInterface)
    this
  end

  def jinit(this, p_name, p_gameInputProcessorInterface) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        PlayerGameInput.jinit(this, BasicArrayListD.jnew(), BasicArrayListD.jnew(), -1)
        GameInputProcessorComposite.jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :gameInputProcessorInterface, p_gameInputProcessorInterface)
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            try do
                l_list = JR.call(this, :jm_getGameKeyEventList, [])
                JR.call(JR.get(this, :gameInputProcessorInterface), :jm_onInput, [l_list])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :UPDATE), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
        end)
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.scall(PlayerGameInput, :jm_toString, [this])]), :jm_append, [JR.get(this, :NAME_LABEL)]), :jm_append, [JR.get(this, :name)]), :jm_toString, [])
  end
end


