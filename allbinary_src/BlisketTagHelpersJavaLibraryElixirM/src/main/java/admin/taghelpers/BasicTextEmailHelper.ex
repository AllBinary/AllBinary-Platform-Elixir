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
# package admin.taghelpers

defmodule BasicTextEmailHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TagHelper
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :hashMap, nil)
    JR.put(this, :pageContext, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
        
        
    nil
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TagHelper.jinit(this)
      jinitfields(this)
        JR.rput(this, :pageContext, p_pageContext)
        JR.rput(this, :hashMap, p_hashMap)
    end)
  end


  def jm_send(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_adminEmailSubject = JR.call(JR.get(this, :hashMap), :jm_get, ["Subject"])
        l_adminEmailTextBody = JR.call(JR.get(this, :hashMap), :jm_get, ["Body"])
        l_adminBasicEmailInfo = AdminEmailInfo.jnew(l_adminEmailSubject, l_adminEmailTextBody)
        l_adminEmailInfo = EmailInfo.jnew(l_adminBasicEmailInfo)
        l_adminUserEmailEventHandler = JR.call(AdminUserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), UserEmailEventNameData.jstatic_INSTALLER()])
        JR.call(l_adminUserEmailEventHandler, :jm_receiveEmailInfo, [UserEmailEventNameData.jstatic_INSTALLER(), l_adminEmailInfo])
    end)
  end
end


