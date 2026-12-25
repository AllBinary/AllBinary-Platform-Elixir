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
# package org.allbinary.graphics.form.item

defmodule LimitCommandsVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Visitor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :isNotSmallDisplay, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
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
      Visitor.jinit(this)
      jinitfields(this)
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        JR.put(this, :isNotSmallDisplay, (((JR.call(l_displayInfo, :jm_isPortrait, []) && (JR.call(l_displayInfo, :jm_getLastHeight, []) > JR.get(ScreenInfo.jm_getInstance(), :SMALL_WIDTH)))) || ((!JR.call(l_displayInfo, :jm_isPortrait, []) && (JR.call(l_displayInfo, :jm_getLastHeight, []) > JR.get(ScreenInfo.jm_getInstance(), :SMALL_HEIGHT))))))
    end)
  end


  def jm_visit(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_command = p_anyType
        l_booleanFactory = BooleanFactory.jm_getInstance()
        if (((JR.get(this, :isNotSmallDisplay) || (JR.call(l_command, :jm_getPriority, []) == 1)) || (l_command == JR.get(GameCommandsFactory.jm_getInstance(), :EXIT_COMMAND))) || (l_command == JR.get(GameCommandsFactory.jm_getInstance(), :EXIT_WITHOUT_PROGRESS_COMMAND))) do
            throw({:jreturn, JR.get(l_booleanFactory, :TRUE)})
        else
            throw({:jreturn, JR.get(l_booleanFactory, :FALSE)})
        end
    end)
  end
end


