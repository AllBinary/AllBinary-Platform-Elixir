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
# package org.allbinary.business.context.modules.storefront

defmodule StoreFrontView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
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


  def jnew(p_storeFrontInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeFrontInterface)
    this
  end

  def jinit(this, p_storeFrontInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Constructing: StoreFrontView for: " <> JR.str(JR.call(p_storeFrontInterface, :jm_getName, [])), this, JR.get(l_commonStrings, :GET_INSTANCE)])
        end
        JR.rput(this, :storeFrontInterface, p_storeFrontInterface)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(JR.get(this, :storeFrontInterface), :jm_toHashMap, [])
        l_storeFrontData = StoreFrontData.jm_getInstance()
        JR.call(l_hashMap, :jm_put, [JR.get(l_storeFrontData, :CURRENTHOMEHOSTNAME), JR.call(JR.get(this, :storeFrontInterface), :jm_getCurrentHomeHostName, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_storeFrontData, :CURRENTHOMEHOSTNAMEPATH), JR.call(JR.get(this, :storeFrontInterface), :jm_getCurrentHomeHostNamePath, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_storeFrontData, :CURRENTHOSTNAME), JR.call(JR.get(this, :storeFrontInterface), :jm_getCurrentHostName, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_storeFrontData, :CURRENTHOSTNAMEPATH), JR.call(JR.get(this, :storeFrontInterface), :jm_getCurrentHostNamePath, [])])
        JR.call(l_hashMap, :jm_put, [BasketData.jstatic_NAME(), JR.call(JR.get(this, :storeFrontInterface), :jm_getBasketName, [])])
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(l_storeFrontData, :NAME), l_hashMap)
        throw({:jreturn, l_node})
    end)
  end
end


