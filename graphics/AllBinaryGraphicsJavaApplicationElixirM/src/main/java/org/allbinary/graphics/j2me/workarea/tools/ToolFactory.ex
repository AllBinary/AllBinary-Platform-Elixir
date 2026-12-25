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
# package org.allbinary.graphics.j2me.workarea.tools

defmodule ToolFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setSelectedTool), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ToolFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :selectedTool, nil)
    JR.put(this, :tool, nil)
    JR.put(this, :SELECTED_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :selectedTool, nil)
        JR.rput(this, :tool, nil)
        JR.rput(this, :SELECTED_LABEL, "Selected: ")
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ToolFactory.jstatic_instance()
  end


  def jm_setSelectedTool(this, p_tool) when (is_binary(p_tool) or is_nil(p_tool)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, [JR.str(JR.get(this, :SELECTED_LABEL)) <> JR.str(p_tool)])
            JR.rput(this, :tool, p_tool)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "setSelectionTool", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getSelectedToolFactory(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Tool In Use: " <> JR.str(JR.get(this, :tool))])
        if (JR.get(this, :tool) != nil) do
            JR.rput(this, :selectedTool, JR.call(GraphicItemFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :tool)]))
            JR.call(JR.get(this, :logUtil), :jm_putF, ["New Tool: " <> JR.str(JR.get(this, :selectedTool)), this, "getSelectedToolFactory"])
            throw({:jreturn, JR.get(this, :selectedTool)})
        else
            throw({:jreturn, nil})
        end
    end)
  end
end


