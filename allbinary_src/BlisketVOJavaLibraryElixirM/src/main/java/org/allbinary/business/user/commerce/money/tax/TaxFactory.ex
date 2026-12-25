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
# package org.allbinary.business.user.commerce.money.tax

defmodule TaxFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TaxFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :TAXATIONFILENAME, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :TAXATIONFILENAME, "taxationMethod.xml")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TaxFactory.jstatic_instance()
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


  def jm_getInstance(this, p_abeClientInformation, p_storeFrontInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getMainPath()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_storeFrontInterface, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.call(l_stringBuffer, :jm_append, ["generic"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.call(l_stringBuffer, :jm_append, ["taxes"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        l_abPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(this, :TAXATIONFILENAME))
        l_transformInfoObjectConfigData = TransformInfoObjectConfigData.jm_getInstance()
        l_data = JR.call(CryptFileReader.jnew(JR.get(l_transformInfoObjectConfigData, :UNCRYPTED_EXTENSION), JR.get(l_transformInfoObjectConfigData, :ENCRYPTED_EXTENSION)), :jm_get, [l_abPath])
        l_document = DomDocumentHelper.jm_create(l_data)
        l_taxNameNodeList = JR.call(l_document, :jm_getElementsByTagName, [TaxData.jstatic_NAME()])
        (jloop_n74266 = fn jloop_n74266, l_index ->
          if (l_index < JR.call(l_taxNameNodeList, :jm_getLength, [])) do
            l_node = JR.call(l_taxNameNodeList, :jm_item, [l_index])
            l_nodeList = JR.call(l_node, :jm_getChildNodes, [])
            if (l_nodeList != nil) do
                l_classNameNode = DomSearchHelper.jm_getNode(DynamicObjectData.jstatic_NAME(), l_nodeList)
                if (l_classNameNode != nil) do
                    l_className = DomNodeHelper.jm_getTextNodeValue(l_classNameNode)
                    throw({:jreturn, JR.call(AbeFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, l_className])})
                else
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAX)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Class Node Null", this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
                    end
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAX)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Tax Name Node Node Children", this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
                end
            end
            jloop_n74266.(jloop_n74266, JR.int32(l_index + 1))
          end
        end
        jloop_n74266.(jloop_n74266, 0))
        throw({:jreturn, SimpleStateTaxModule.jnew()})
    end)
  end
end


