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
# package org.allbinary.game.identification

defmodule CompositeGroup do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: GameGroup
  def jparam_type(:jm_isInGroup), do: GameGroup
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :groupInterface, nil)
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.rput(this, :list, BasicArrayListD.jnew())
    nil
  end


  def jnew(p_groupInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_groupInterface)
    this
  end

  def jinit(this, p_groupInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :groupInterface, p_groupInterface)
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_clear, [])
    end)
  end


  def jm_add(this, p_groupInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        l_groupCommonFactory = GroupCommonFactory.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_groupCommonFactory, :ADDING_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_groupInterface, :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_groupCommonFactory, :TO_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.get(this, :groupInterface)])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(l_commonStrings, :ADD)])
        JR.call(JR.get(this, :list), :jm_add, [p_groupInterface])
    end)
  end


  def jm_isInGroup(this, p_groupInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :list), :jm_contains, [p_groupInterface]) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getGroup(this) do
    _ = this
    JR.get(this, :groupInterface)
  end
end


