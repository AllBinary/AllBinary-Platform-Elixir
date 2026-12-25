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
# package org.allbinary.input.automation.actions.script.condition

defmodule ProfileActionScriptConditionFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance(p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :profileActionScriptConditionInterface, nil)
        if (DomSearchHelper.jm_getNodeNoThrow(ColorAtActionScriptConditionData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, [])) != nil) do
            JR.lset(f, :profileActionScriptConditionInterface, ColorAtActionScriptCondition.jnew(p_node))
        else
            if (DomSearchHelper.jm_getNodeNoThrow(TimeIntervalActionScriptConditionData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, [])) != nil) do
            JR.lset(f, :profileActionScriptConditionInterface, TimeIntervalActionScriptCondition.jnew(p_node))
        else
            if (DomSearchHelper.jm_getNodeNoThrow(AlwaysActionScriptConditionData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, [])) != nil) do
            JR.lset(f, :profileActionScriptConditionInterface, AlwaysActionScriptCondition.jnew(p_node))
        end
        end
        end
        throw({:jreturn, JR.lget(f, :profileActionScriptConditionInterface)})
    end)
  end
end


