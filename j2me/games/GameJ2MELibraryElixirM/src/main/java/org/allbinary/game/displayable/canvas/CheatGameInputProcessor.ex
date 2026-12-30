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
# package org.allbinary.game.displayable.canvas

defmodule CheatGameInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PlayerGameInput
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_inputProcessor(), do: JR.static_get(__MODULE__, :inputProcessor, fn -> nil end)
  def jstatic_set_inputProcessor(value), do: JR.static_put(__MODULE__, :inputProcessor, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :inputProcessor, fn -> jstatic_set_inputProcessor(SpecialGameInputFactory.jstatic_NO_SPECIAL_GAME_INPUT()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :PROCESS_GAME, nil)
    JR.put(this, :gameCanvas, nil)
    JR.put(this, :gameKeyFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :PROCESS_GAME, "processGame")
        
        JR.rput(this, :gameKeyFactory, GameKeyFactory.jm_getInstance())
    nil
  end


  def jnew(p_gameCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameCanvas)
    this
  end

  def jinit(this, p_gameCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        PlayerGameInput.jinit(this, BasicArrayListD.jnew(), BasicArrayListD.jnew(), -1)
        CheatGameInputProcessor.jinitfields(this)
        JR.rput(this, :gameCanvas, p_gameCanvas)
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            try do
                l_gameLayerManager = JR.call(JR.get(this, :gameCanvas), :jm_getLayerManager, [])
                l_list = JR.call(this, :jm_getGameKeyEventList, [])
                l_size = JR.call(l_list, :jm_size, [])
                JR.lset(f, :index, 0)
                JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
                    l_anyType = JR.aget(JR.get(l_list, :objectArray), JR.lget(f, :index))
                    l_key = GameKeyEventUtil.jm_getKey(l_anyType)
                    if (l_key == JR.call(JR.get(JR.get(this, :gameKeyFactory), :LEVEL_DOWN), :jm_getId, [])) do
                        JR.call(CheatGameInputProcessor.jstatic_inputProcessor(), :jm_strafeLeft, [])
                        throw(:jbreak)
                    else
                        if (l_key == JR.call(JR.get(JR.get(this, :gameKeyFactory), :LEVEL_UP), :jm_getId, [])) do
                        JR.call(CheatGameInputProcessor.jstatic_inputProcessor(), :jm_strafeRight, [])
                        throw(:jbreak)
                    end
                    end
                    if (l_key == JR.call(JR.get(JR.get(this, :gameKeyFactory), :LEFT), :jm_getId, [])) do
                        JR.call(CheatGameInputProcessor.jstatic_inputProcessor(), :jm_left, [])
                        throw(:jbreak)
                    else
                        if (l_key == JR.call(JR.get(JR.get(this, :gameKeyFactory), :RIGHT), :jm_getId, [])) do
                        JR.call(CheatGameInputProcessor.jstatic_inputProcessor(), :jm_right, [])
                        throw(:jbreak)
                    else
                        if (l_key == JR.call(JR.get(JR.get(this, :gameKeyFactory), :UP), :jm_getId, [])) do
                        JR.call(CheatGameInputProcessor.jstatic_inputProcessor(), :jm_up, [])
                        throw(:jbreak)
                    else
                        if (l_key == JR.call(JR.get(JR.get(this, :gameKeyFactory), :DOWN), :jm_getId, [])) do
                        JR.call(CheatGameInputProcessor.jstatic_inputProcessor(), :jm_down, [])
                        throw(:jbreak)
                    else
                        if (l_key == JR.call(JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM1), :jm_getId, [])) do
                        JR.call(CheatGameInputProcessor.jstatic_inputProcessor(), :jm_special1, [l_gameLayerManager, GameKeyEvent.jstatic_NONE()])
                        throw(:jbreak)
                    else
                        if (l_key == JR.call(JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM3), :jm_getId, [])) do
                        JR.call(CheatGameInputProcessor.jstatic_inputProcessor(), :jm_special2, [l_gameLayerManager, GameKeyEvent.jstatic_NONE()])
                        throw(:jbreak)
                    end
                    end
                    end
                    end
                    end
                    end
                end)
                JR.call(l_list, :jm_clear, [])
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
end


