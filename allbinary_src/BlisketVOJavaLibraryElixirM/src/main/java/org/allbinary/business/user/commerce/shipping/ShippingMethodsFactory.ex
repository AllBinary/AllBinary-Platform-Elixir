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
# package org.allbinary.business.user.commerce.shipping

defmodule ShippingMethodsFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SHIPPINGMETHODSFILEPATHSTRING(), do: JR.static_get(__MODULE__, :SHIPPINGMETHODSFILEPATHSTRING, fn -> nil end)
  def jstatic_set_SHIPPINGMETHODSFILEPATHSTRING(value), do: JR.static_put(__MODULE__, :SHIPPINGMETHODSFILEPATHSTRING, value)
def jstatic_SHIPPINGMETHODSFILENAME(), do: "shippingMethods.xml"
  def jstatic_set_SHIPPINGMETHODSFILENAME(value), do: JR.static_put(__MODULE__, :SHIPPINGMETHODSFILENAME, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.lset(f, :sep, JR.get(AbPathData.jm_getInstance(), :SEPARATOR))
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :sep)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["generic"])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :sep)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["shipping"])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :sep)])
        ShippingMethodsFactory.jstatic_set_SHIPPINGMETHODSFILEPATHSTRING(JR.call(JR.lget(f, :stringBuffer), :jm_toString, []))
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :defaultShippingMethodInterface, nil)
    JR.put(this, :document, nil)
    JR.put(this, :shippingVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end



  def jnew(p_abeClientInformation, p_storeFrontInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_storeFrontInterface)
    this
  end

  def jinit(this, p_abeClientInformation, p_storeFrontInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_stringBuffer = StringMaker.jnew()
        l_sep = JR.get(AbPathData.jm_getInstance(), :SEPARATOR)
        JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getMainPath()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_storeFrontInterface, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [l_sep])
        JR.call(l_stringBuffer, :jm_append, [ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILEPATHSTRING()])
        l_abPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILENAME())
        l_data = JR.call(CryptFileReader.jnew(JR.get(TransformInfoObjectConfigData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(TransformInfoObjectConfigData.jm_getInstance(), :ENCRYPTED_EXTENSION)), :jm_get, [l_abPath])
        JR.rput(this, :document, DomDocumentHelper.jm_create(l_data))
        JR.rput(this, :shippingVector, BasicArrayListD.jnew())
        l_nodeList = JR.call(JR.get(this, :document), :jm_getElementsByTagName, [ShippingMethodsData.jstatic_NAME()])
        (jloop_n73940 = fn jloop_n73940, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_node = JR.call(l_nodeList, :jm_item, [l_index])
            l_shippingMethodNodeChildren = JR.call(l_node, :jm_getChildNodes, [])
            l_shippingMethodNameNode = DomSearchHelper.jm_getNode(ShippingMethodData.jstatic_NAME(), l_shippingMethodNodeChildren)
            l_classNameNode = DomSearchHelper.jm_getNode(DynamicObjectData.jstatic_NAME(), JR.call(l_shippingMethodNameNode, :jm_getChildNodes, []))
            l_shippingMethodClassName = DomNodeHelper.jm_getTextNodeValue(l_classNameNode)
            l_shippingMethodInterface = JR.call(AbeFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, l_shippingMethodClassName])
            JR.call(JR.get(this, :shippingVector), :jm_add, [l_shippingMethodInterface])
            l_defaultShippingMethodNameNode = DomSearchHelper.jm_getNode(ShippingMethodData.jstatic_DEFAULT(), JR.call(l_shippingMethodNameNode, :jm_getChildNodes, []))
            l_defaultShippingMethodNameNodeValue = DomNodeHelper.jm_getTextNodeValue(l_defaultShippingMethodNameNode)
            if ((l_defaultShippingMethodNameNodeValue != nil) && (JR.call(l_defaultShippingMethodNameNodeValue, :jm_compareTo, [ShippingMethodData.jstatic_DEFAULT()]) == 0)) do
                JR.rput(this, :defaultShippingMethodInterface, l_shippingMethodInterface)
            end
            jloop_n73940.(jloop_n73940, JR.int32(l_index + 1))
          end
        end
        jloop_n73940.(jloop_n73940, 0))
        if (JR.call(JR.get(this, :shippingVector), :jm_size, []) < 1) do
            JR.rput(this, :defaultShippingMethodInterface, BasicWeightShippingModuleView.jnew())
            JR.call(JR.get(this, :shippingVector), :jm_add, [JR.get(this, :defaultShippingMethodInterface)])
            JR.call(JR.get(this, :shippingVector), :jm_add, [NoShippingModuleView.jnew()])
        end
    end)
  end


  def jm_getInstance(this) do
    _ = this
    JR.get(this, :shippingVector)
  end


  def jm_getDefaultInstance(this) do
    _ = this
    JR.get(this, :defaultShippingMethodInterface)
  end
end


