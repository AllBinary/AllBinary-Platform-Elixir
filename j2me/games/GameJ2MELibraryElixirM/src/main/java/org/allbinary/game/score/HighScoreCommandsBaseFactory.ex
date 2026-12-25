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
# package org.allbinary.game.score

defmodule HighScoreCommandsBaseFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isHighScoreCommand), do: Command
  def jparam_type(:jm_getIndex), do: Command
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :HIGH_SCORE_COMMANDS, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_HIGH_SCORE_COMMANDS) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_HIGH_SCORE_COMMANDS)
    this
  end

  def jinit(this, p_HIGH_SCORE_COMMANDS) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :HIGH_SCORE_COMMANDS, p_HIGH_SCORE_COMMANDS)
    end)
  end


  def jm_isHighScoreCommand(this, p_command) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n69198 = fn jloop_n69198, l_index ->
          if (l_index >= 0) do
            if (p_command == JR.aget(JR.get(this, :HIGH_SCORE_COMMANDS), l_index)) do
                throw({:jreturn, true})
            end
            jloop_n69198.(jloop_n69198, JR.int32(l_index - 1))
          end
        end
        jloop_n69198.(jloop_n69198, JR.int32(JR.alength(JR.get(this, :HIGH_SCORE_COMMANDS)) - 1)))
        throw({:jreturn, false})
    end)
  end


  def jm_getIndex(this, p_command) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n69401 = fn jloop_n69401, l_index ->
          if (l_index >= 0) do
            if (p_command == JR.aget(JR.get(this, :HIGH_SCORE_COMMANDS), l_index)) do
                throw({:jreturn, l_index})
            end
            jloop_n69401.(jloop_n69401, JR.int32(l_index - 1))
          end
        end
        jloop_n69401.(jloop_n69401, JR.int32(JR.alength(JR.get(this, :HIGH_SCORE_COMMANDS)) - 1)))
        throw({:jexception, JR.exception("Exception", "No Such Command")})
    end)
  end
end


