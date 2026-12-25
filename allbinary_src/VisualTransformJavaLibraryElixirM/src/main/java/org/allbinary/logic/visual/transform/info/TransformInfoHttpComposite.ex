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
# package org.allbinary.logic.visual.transform.info

defmodule TransformInfoHttpComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :transformInfoInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
    nil
  end


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
    end)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.get(this, :transformInfoInterface)
  end


  def jm_getWeblisketSession(this) do
    _ = this
    WeblisketSession.jnew(JR.call(this, :jm_getPropertiesHashMap, []), JR.call(this, :jm_getPageContext, []))
  end


  def jm_getPageContext(this) do
    _ = this
    JR.call(JR.get(this, :transformInfoInterface), :jm_getPageContext, [])
  end


  def jm_getPropertiesHashMap(this) do
    _ = this
    JR.call(JR.get(this, :transformInfoInterface), :jm_getPropertiesHashMap, [])
  end
end


