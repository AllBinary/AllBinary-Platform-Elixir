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

defmodule DemoCanvasBasicStartInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicMenuInputProcessor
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


  def jnew(p_gameKeyEventList, p_gameCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameKeyEventList, p_gameCanvas)
    this
  end

  def jinit(this, p_gameKeyEventList, p_gameCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicMenuInputProcessor.jinit(this, p_gameKeyEventList, -1, p_gameCanvas)
        DemoCanvasBasicStartInputProcessor.jinitfields(this)
    end)
  end


  def jm_processInputList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_list = JR.call(this, :jm_getGameKeyEventList, [])
        l_size = JR.call(l_list, :jm_size, [])
        JR.lset(f, :gameKeyEvent, nil)
        (jloop_n76914 = fn jloop_n76914, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :gameKeyEvent, JR.aget(JR.get(l_list, :objectArray), l_index))
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Start GameKey: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :gameKeyEvent)])]), :jm_toString, []), this, JR.get(GameInputStrings.jm_getInstance(), :PROCESS_INPUT)])
            jloop_n76914.(jloop_n76914, JR.int32(l_index + 1))
          end
        end
        jloop_n76914.(jloop_n76914, 0))
        JR.call(JR.call(JR.call(this, :jm_getCanvas, []), :jm_getCustomCommandListener, []), :jm_commandAction, [JR.get(GameCommandsFactory.jm_getInstance(), :START_COMMAND), NullCanvas.jstatic_NULL_CANVAS()])
        throw({:jreturn, l_size})
    end)
  end
end


