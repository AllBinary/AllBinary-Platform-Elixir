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
# package org.allbinary.business.user.commerce.money.tax.modules

defmodule SimpleStateTaxModule do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TaxModuleInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :streetAddress, nil)
    JR.put(this, :storeFrontInterface, nil)
    JR.put(this, :ALL, nil)
    JR.put(this, :STATETAXPATH, nil)
    JR.put(this, :STATETAXFILE, nil)
    JR.put(this, :document, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        JR.rput(this, :ALL, JR.get(CommonPhoneStrings.jm_getInstance(), :STAR))
        JR.rput(this, :STATETAXPATH, "/generic/taxes/")
        JR.rput(this, :STATETAXFILE, "stateTaxation.xml")
        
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


  def jm_getTaxRate(this, p_streetAddress, p_storeFrontInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :streetAddress, p_streetAddress)
        JR.rput(this, :storeFrontInterface, p_storeFrontInterface)
        l_fileAbPath = AbPath.jnew(JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)) <> JR.str(JR.call(JR.get(this, :storeFrontInterface), :jm_getName, [])) <> JR.str(JR.get(this, :STATETAXPATH)), JR.get(this, :STATETAXFILE))
        l_data = JR.call(CryptFileReader.jnew(JR.get(TransformInfoObjectConfigData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(TransformInfoObjectConfigData.jm_getInstance(), :ENCRYPTED_EXTENSION)), :jm_get, [l_fileAbPath])
        JR.rput(this, :document, DomDocumentHelper.jm_create(l_data))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAX)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Tax Doc: " <> JR.str(XmlDocumentHelper.jm_toString(JR.get(this, :document))), this, "getTaxRate"])
        end
        JR.lset(f, :state, JR.call(JR.get(this, :streetAddress), :jm_getState, []))
        l_country = JR.call(JR.get(this, :streetAddress), :jm_getCountry, [])
        JR.lset(f, :state, String.upcase(JR.lget(f, :state)))
        l_nodeList = JR.call(JR.get(this, :document), :jm_getElementsByTagName, [TaxData.jstatic_NAME()])
        (jloop_n74137 = fn jloop_n74137, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_node = JR.call(l_nodeList, :jm_item, [l_index])
            l_taxNodeChildren = JR.call(l_node, :jm_getChildNodes, [])
            l_streetAddressNode = DomSearchHelper.jm_getNode(StreetAddressData.jstatic_NAME(), l_taxNodeChildren)
            l_taxableStreetAddress = StreetAddress.jnew(l_streetAddressNode)
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            if ((!JR.call(l_stringValidationUtil, :jm_isEmpty, [l_country]) && !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(l_taxableStreetAddress, :jm_getCountry, [])])) && (JR.call(l_country, :jm_compareTo, [JR.call(l_taxableStreetAddress, :jm_getCountry, [])]) == 0)) do
                if (((JR.lget(f, :state) != nil) && (JR.call(l_taxableStreetAddress, :jm_getState, []) != nil)) && (JR.call(JR.lget(f, :state), :jm_compareTo, [JR.call(l_taxableStreetAddress, :jm_getState, [])]) == 0)) do
                    l_rateNode = DomSearchHelper.jm_getNode(TaxData.jstatic_RATE(), l_taxNodeChildren)
                    l_taxRate = DomNodeHelper.jm_getTextNodeValue(l_rateNode)
                    l_taxRateFloat = ((JR.call(l_taxRate, :jm_floatValue, []) * 1.0) * 0.01)
                    throw({:jreturn, l_taxRateFloat})
                end
            end
            jloop_n74137.(jloop_n74137, JR.int32(l_index + 1))
          end
        end
        jloop_n74137.(jloop_n74137, 0))
        throw({:jreturn, 0})
    end)
  end


  def jm_isValid(this, p_streetAddress, p_storeFrontInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.rput(this, :streetAddress, p_streetAddress)
            JR.rput(this, :storeFrontInterface, p_storeFrontInterface)
            l_fileAbPath = AbPath.jnew(JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)) <> JR.str(JR.call(JR.get(this, :storeFrontInterface), :jm_getName, [])) <> JR.str(JR.get(this, :STATETAXPATH)), JR.get(this, :STATETAXFILE))
            l_data = JR.call(CryptFileReader.jnew(JR.get(TransformInfoObjectConfigData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(TransformInfoObjectConfigData.jm_getInstance(), :ENCRYPTED_EXTENSION)), :jm_get, [l_fileAbPath])
            JR.rput(this, :document, DomDocumentHelper.jm_create(l_data))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAX)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Tax Doc: " <> JR.str(XmlDocumentHelper.jm_toString(JR.get(this, :document))), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            l_country = JR.call(JR.get(this, :streetAddress), :jm_getCountry, [])
            l_rootNode = JR.call(JR.call(JR.get(this, :document), :jm_getElementsByTagName, [JR.get(TransformInfoObjectConfigData.jm_getInstance(), :NAME)]), :jm_item, [0])
            l_nodeList = JR.call(JR.get(this, :document), :jm_getElementsByTagName, [TaxData.jstatic_NAME()])
            (jloop_n75754 = fn jloop_n75754, l_index ->
              if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
                l_node = JR.call(l_nodeList, :jm_item, [l_index])
                l_taxNodeChildren = JR.call(l_node, :jm_getChildNodes, [])
                l_streetAddressNode = DomSearchHelper.jm_getNode(StreetAddressData.jstatic_NAME(), l_taxNodeChildren)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAX)]) do
                    l_stringBuffer = StringMaker.jnew()
                    JR.call(l_stringBuffer, :jm_append, ["StreetAddress Node: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(l_streetAddressNode, :jm_getNodeName, [])])
                    JR.call(l_stringBuffer, :jm_append, [" Value: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(l_streetAddressNode, :jm_getNodeValue, [])])
                    JR.call(l_stringBuffer, :jm_append, [" Number Of Children: "])
                    JR.call(l_stringBuffer, :jm_appendint, [JR.int32(JR.call(JR.call(l_streetAddressNode, :jm_getChildNodes, []), :jm_getLength, []))])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                l_taxableStreetAddress = StreetAddress.jnew(l_streetAddressNode)
                l_stringValidationUtil = StringValidationUtil.jm_getInstance()
                if ((!JR.call(l_stringValidationUtil, :jm_isEmpty, [l_country]) && !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(l_taxableStreetAddress, :jm_getCountry, [])])) && (JR.call(JR.call(l_taxableStreetAddress, :jm_getCountry, []), :jm_compareTo, [JR.get(this, :ALL)]) == 0)) do
                    throw({:jreturn, true})
                end
                if ((!JR.call(l_stringValidationUtil, :jm_isEmpty, [l_country]) && !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(l_taxableStreetAddress, :jm_getCountry, [])])) && (JR.call(l_country, :jm_compareTo, [JR.call(l_taxableStreetAddress, :jm_getCountry, [])]) == 0)) do
                    l_state = JR.call(JR.get(this, :streetAddress), :jm_getState, [])
                    if (l_state != nil) do
                        throw({:jreturn, true})
                    end
                end
                jloop_n75754.(jloop_n75754, JR.int32(l_index + 1))
              end
            end
            jloop_n75754.(jloop_n75754, 0))
            throw({:jreturn, false})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


