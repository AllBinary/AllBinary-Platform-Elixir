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
# package org.allbinary.business.category

defmodule CategoryView do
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
    JR.put(this, :categoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_categoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_categoryInterface)
    this
  end

  def jinit(this, p_categoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :categoryInterface, p_categoryInterface)
    end)
  end


  def jm_getCategoryInterface(this) do
    _ = this
    JR.get(this, :categoryInterface)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_node = JR.call(p_document, :jm_createElement, [JR.get(CategoryData.jm_getInstance(), :NAME)])
        l_childCategoryVector = JR.call(JR.get(this, :categoryInterface), :jm_getChildNodes, [])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Children: " <> JR.str(JR.call(l_childCategoryVector, :jm_size, [])), this, "toXmlNode"])
        end
        l_size = JR.call(l_childCategoryVector, :jm_size, [])
        (jloop_n71171 = fn jloop_n71171, l_i ->
          if (l_i < l_size) do
            l_anyType = JR.call(l_childCategoryVector, :jm_get, [l_i])
            JR.lset(f, :categoryPropertiesInterface, nil)
            if InterfaceUtil.jm_isImplemented("CategoryPropertiesInterface", l_anyType) do
                JR.lset(f, :categoryPropertiesInterface, l_anyType)
            else
                if InterfaceUtil.jm_isImplemented("CategoryInterface", l_anyType) do
                l_categoryInterface = l_anyType
                JR.lset(f, :categoryPropertiesInterface, JR.call(l_categoryInterface, :jm_getProperties, []))
            else
                l_isImpl = InterfaceUtil.jm_viewAll(JR.class_name(l_anyType), JR.get(CommonSeps.jm_getInstance(), :NEW_LINE))
                throw({:jexception, JR.exception("Exception", "CategoryView found unknown object.\n" <> "Show Testing:" <> JR.str(l_isImpl))})
            end
            end
            l_childCategoryNode = JR.call(CategoryPropertiesView.jnew(JR.lget(f, :categoryPropertiesInterface)), :jm_toXmlNode, [p_document])
            JR.call(l_node, :jm_appendChild, [l_childCategoryNode])
            jloop_n71171.(jloop_n71171, JR.int32(l_i + 1))
          end
        end
        jloop_n71171.(jloop_n71171, 0))
        throw({:jreturn, l_node})
    end)
  end
end


