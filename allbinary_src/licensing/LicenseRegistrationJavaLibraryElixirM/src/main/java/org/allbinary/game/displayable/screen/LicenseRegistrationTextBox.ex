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
# package org.allbinary.game.displayable.screen

defmodule LicenseRegistrationTextBox do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CustomTextBox
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_DISPLAY_COMMAND(), do: JR.static_get(__MODULE__, :DISPLAY_COMMAND, fn -> nil end)
  def jstatic_set_DISPLAY_COMMAND(value), do: JR.static_put(__MODULE__, :DISPLAY_COMMAND, value)
def jstatic_SUBMIT_COMMAND(), do: JR.static_get(__MODULE__, :SUBMIT_COMMAND, fn -> nil end)
  def jstatic_set_SUBMIT_COMMAND(value), do: JR.static_put(__MODULE__, :SUBMIT_COMMAND, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DISPLAY_COMMAND, fn -> jstatic_set_DISPLAY_COMMAND(Command.jnew("Register", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 3)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SUBMIT_COMMAND, fn -> jstatic_set_SUBMIT_COMMAND(Command.jnew("Submit", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 3)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :pleaseWaitPaintable, nil)
    JR.put(this, :paintable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :pleaseWaitPaintable, SimpleTextPaintable.jnew(JR.get(JR.get(this, :commonStrings), :PLEASE_WAIT), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        JR.rput(this, :paintable, NullPaintable.jm_getInstance())
    nil
  end


  def jnew(p_cmdListener, p_backgrounBasicColor, p_foregroundBasicColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_cmdListener, p_backgrounBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_cmdListener, p_backgrounBasicColor, p_foregroundBasicColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CustomTextBox.jinit(this, p_cmdListener, "Enter Registration Code:", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), 60, TextField.jstatic_ANY(), MidpFont.jm_getDefaultFont(), p_backgrounBasicColor, p_foregroundBasicColor)
        LicenseRegistrationTextBox.jinitfields(this)
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_addCommand, [JR.get(GameCommandsFactory.jm_getInstance(), :CLOSE_AND_SHOW_GAME_CANVAS)])
        JR.call(this, :jm_addCommand, [JR.get(GameCommandsFactory.jm_getInstance(), :TOGGLE_KEYBOARD)])
        JR.call(this, :jm_addCommand, [LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND()])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_virtualKeyboardEventHandler = VirtualKeyboardEventHandler.jm_getInstance()
            JR.call(l_virtualKeyboardEventHandler, :jm_fireEvent, [JR.get(l_virtualKeyboardEventHandler, :SHOW_EVENT)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "open", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        JR.scall(CustomTextBox, :jm_open, [this])
        JR.rput(this, :paintable, NullPaintable.jm_getInstance())
        JR.call(this, :jm_repaint, [])
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_virtualKeyboardEventHandler = VirtualKeyboardEventHandler.jm_getInstance()
            JR.call(l_virtualKeyboardEventHandler, :jm_fireEvent, [JR.get(l_virtualKeyboardEventHandler, :HIDE_EVENT)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "open", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        JR.rput(this, :paintable, JR.get(this, :pleaseWaitPaintable))
        JR.call(this, :jm_repaint, [])
        JR.scall(CustomTextBox, :jm_close, [this])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(CustomTextBox, :jm_paint, [this, p_graphics])
        JR.call(JR.get(this, :paintable), :jm_paint, [p_graphics])
    end)
  end


  def jm_submit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commandListener = JR.call(this, :jm_getCustomCommandListener, [])
        JR.call(l_commandListener, :jm_commandAction, [LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND(), this])
    end)
  end
end


