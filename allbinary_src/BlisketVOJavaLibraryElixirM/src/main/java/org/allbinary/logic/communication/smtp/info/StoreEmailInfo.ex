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

defmodule StoreEmailInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEmailInfo
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :storeFrontInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_storeFrontInterface, p_subject, p_textBody) when (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_textBody) or is_nil(p_textBody)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeFrontInterface, p_subject, p_textBody)
    this
  end

  def jinit(this, p_storeFrontInterface, p_subject, p_textBody) when (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_textBody) or is_nil(p_textBody)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicEmailInfo.jinit(this, p_subject, p_textBody)
        StoreEmailInfo.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        end
        JR.rput(this, :storeFrontInterface, p_storeFrontInterface)
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_contextConfigurationInterface = JR.call(JR.get(this, :storeFrontInterface), :jm_getContextConfigurationInterface, [])
        l_emailServerConfigurationInterface = JR.call(l_contextConfigurationInterface, :jm_getEmailServerConfigurationInterface, [])
        JR.call(this, :jm_setEmailServerConfigurationInterface, [l_emailServerConfigurationInterface])
    end)
  end
end


