# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.graphics.displayable.screen

defmodule CommandForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Form
  def jinterfaces(), do: [MyCommandInterface, GameMenuListener]
  def jstatic_method?(:jm_getNullCommandForm, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_addCommand), do: Command
  def jparam_type(_), do: nil

def jstatic_NULL_COMMAND_FORM(), do: JR.static_get(__MODULE__, :NULL_COMMAND_FORM, fn -> nil end)
  def jstatic_set_NULL_COMMAND_FORM(value), do: JR.static_put(__MODULE__, :NULL_COMMAND_FORM, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_COMMAND_FORM, fn -> jstatic_set_NULL_COMMAND_FORM(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :repaintProcessor, nil)
    JR.put(this, :commandStack, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :repaintProcessor, JR.call(ScreenRepaintProcessorFactory.jm_getInstance(), :jm_create, [this]))
        
    nil
  end


  def jm_getNullCommandForm() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (CommandForm.jstatic_NULL_COMMAND_FORM() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            CommandForm.jstatic_set_NULL_COMMAND_FORM(CommandForm.jnew(NullCommandListener.jstatic_NULL_COMMAND_LISTENER(), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(BasicColorFactory.jm_getInstance(), :BLACK), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        end
        throw({:jreturn, CommandForm.jstatic_NULL_COMMAND_FORM()})
    end)
  end


  def jnew(p_commandListener, p_formTitle, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_formTitle) or is_nil(p_formTitle)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_commandListener, p_formTitle, p_backgrounBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_commandListener, p_formTitle, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_formTitle) or is_nil(p_formTitle)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Form.jinit(this, p_formTitle)
        CommandForm.jinitfields(this)
        JR.rput(this, :commandStack, JR.call(StdUtil.jm_getInstance(), :jm_createStack, []))
        try do
            JR.call(JR.get(this, :repaintProcessor), :jm_process, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "open"])
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CLOSE)])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :repaintProcessor), :jm_process, [])
    end)
  end


  def jm_getSourceId(this) do
    _ = this
    0
  end


  def jm_addCommand(this, p_command) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :commandStack), :jm_push, [p_command])
        JR.scall(Form, :jm_addCommand, [this, p_command])
    end)
  end


  def jm_removeAllCommands(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :commandStack), :jm_size, [])
        (jloop_n78784 = fn jloop_n78784, l_index ->
          if (l_index < l_size) do
            JR.scall(Form, :jm_removeCommand, [this, JR.call(JR.get(this, :commandStack), :jm_pop, [])])
            jloop_n78784.(jloop_n78784, JR.int32(l_index + 1))
          end
        end
        jloop_n78784.(jloop_n78784, 0))
    end)
  end
end


