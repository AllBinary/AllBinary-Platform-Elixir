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
# package org.allbinary.logic.communication.smtp.info

defmodule EmailInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicEmailInfo, nil)
    JR.put(this, :htmlAttachment, nil)
    JR.put(this, :contentBase, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_basicEmailInfo) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicEmailInfo)
    this
  end

  def jinit(this, p_basicEmailInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        end
        __MODULE__.jm_init(this, p_basicEmailInfo, nil, nil)
    end)
  end


  def jnew(p_basicEmailInfo, p_htmlAttachment, p_contentBase) when (is_binary(p_htmlAttachment) or is_nil(p_htmlAttachment)) and (is_binary(p_contentBase) or is_nil(p_contentBase)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicEmailInfo, p_htmlAttachment, p_contentBase)
    this
  end

  def jinit(this, p_basicEmailInfo, p_htmlAttachment, p_contentBase) when (is_binary(p_htmlAttachment) or is_nil(p_htmlAttachment)) and (is_binary(p_contentBase) or is_nil(p_contentBase)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        end
        __MODULE__.jm_init(this, p_basicEmailInfo, nil, nil)
    end)
  end


  def jm_init(this, p_basicEmailInfo, p_htmlAttachment, p_contentBase) when (is_binary(p_htmlAttachment) or is_nil(p_htmlAttachment)) and (is_binary(p_contentBase) or is_nil(p_contentBase)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicEmailInfo, p_basicEmailInfo)
        JR.rput(this, :htmlAttachment, p_htmlAttachment)
        JR.rput(this, :contentBase, p_contentBase)
    end)
  end


  def jm_getBasicEmailInfo(this) do
    _ = this
    JR.get(this, :basicEmailInfo)
  end


  def jm_getHtmlAttachment(this) do
    _ = this
    JR.get(this, :htmlAttachment)
  end


  def jm_getContentBase(this) do
    _ = this
    JR.get(this, :contentBase)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "Email Info: \n " <> JR.str(JR.call(JR.call(this, :jm_getBasicEmailInfo, []), :jm_toString, []))})
    end)
  end
end


