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
# package org.allbinary.business.user.address

defmodule StreetAddress do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setId), do: String
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setStreet), do: String
  def jparam_type(:jm_setCity), do: String
  def jparam_type(:jm_setState), do: String
  def jparam_type(:jm_setCode), do: String
  def jparam_type(:jm_setCountry), do: String
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :id, nil)
    JR.put(this, :name, nil)
    JR.put(this, :street, nil)
    JR.put(this, :city, nil)
    JR.put(this, :state, nil)
    JR.put(this, :code, nil)
    JR.put(this, :country, nil)
    JR.put(this, :isDefault, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
        JR.put(this, :isDefault, false)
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


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    cond do
      JR.instance_of(p_node, Node) -> jctor_N72371(this, p_node)
      JR.instance_of(p_node, StreetAddress) -> jctor_N73231(this, p_node)
      JR.instance_of(p_node, HttpServletRequest) -> jctor_N73583(this, p_node)
      true -> jctor_N74370(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N72371, [Node]}, {:jctor_N73231, [StreetAddress]}, {:jctor_N73583, [HttpServletRequest]}, {:jctor_N74370, [J.HashMap]}]


  def jctor_N72371(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_nameNode = DomSearchHelper.jm_getNode(StreetAddressData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :name, DomNodeHelper.jm_getTextNodeValue(l_nameNode))
        l_streetNode = DomSearchHelper.jm_getNode(StreetAddressData.jstatic_STREET(), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :street, DomNodeHelper.jm_getTextNodeValue(l_streetNode))
        l_cityNode = DomSearchHelper.jm_getNode(StreetAddressData.jstatic_CITY(), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :city, DomNodeHelper.jm_getTextNodeValue(l_cityNode))
        l_stateNode = DomSearchHelper.jm_getNode(StreetAddressData.jstatic_STATE(), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :state, DomNodeHelper.jm_getTextNodeValue(l_stateNode))
        l_codeNode = DomSearchHelper.jm_getNode(StreetAddressData.jstatic_CODE(), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :code, DomNodeHelper.jm_getTextNodeValue(l_codeNode))
        l_countryNode = DomSearchHelper.jm_getNode(StreetAddressData.jstatic_COUNTRY(), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :country, DomNodeHelper.jm_getTextNodeValue(l_countryNode))
        __MODULE__.jm_log(this)
    end)
  end

  def jctor_N73231(this, p_streetAddress) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :id, JR.call(p_streetAddress, :jm_getId, []))
        JR.rput(this, :name, JR.call(p_streetAddress, :jm_getName, []))
        JR.rput(this, :street, JR.call(p_streetAddress, :jm_getStreet, []))
        JR.rput(this, :city, JR.call(p_streetAddress, :jm_getCity, []))
        JR.rput(this, :state, JR.call(p_streetAddress, :jm_getState, []))
        JR.rput(this, :code, JR.call(p_streetAddress, :jm_getCode, []))
        JR.rput(this, :country, JR.call(p_streetAddress, :jm_getCountry, []))
        JR.put(this, :isDefault, JR.call(p_streetAddress, :jm_isDefault, []))
        __MODULE__.jm_log(this)
    end)
  end

  def jctor_N73583(this, p_request) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setId, [JR.call(p_request, :jm_getParameter, [StreetAddressData.jstatic_ID()])])
        JR.call(this, :jm_setName, [JR.call(p_request, :jm_getParameter, [StreetAddressData.jstatic_NAME()])])
        JR.call(this, :jm_setStreet, [JR.call(p_request, :jm_getParameter, [StreetAddressData.jstatic_STREET()])])
        JR.call(this, :jm_setCity, [JR.call(p_request, :jm_getParameter, [StreetAddressData.jstatic_CITY()])])
        JR.call(this, :jm_setState, [JR.call(p_request, :jm_getParameter, [StreetAddressData.jstatic_STATE()])])
        JR.call(this, :jm_setCode, [JR.call(p_request, :jm_getParameter, [StreetAddressData.jstatic_CODE()])])
        JR.call(this, :jm_setCountry, [JR.call(p_request, :jm_getParameter, [StreetAddressData.jstatic_COUNTRY()])])
        __MODULE__.jm_log(this)
    end)
  end

  def jctor_N74370(this, p_address) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :id, JR.call(p_address, :jm_get, [StreetAddressData.jstatic_ID()]))
        JR.rput(this, :name, JR.call(p_address, :jm_get, [StreetAddressData.jstatic_NAME()]))
        JR.rput(this, :street, JR.call(p_address, :jm_get, [StreetAddressData.jstatic_STREET()]))
        JR.rput(this, :city, JR.call(p_address, :jm_get, [StreetAddressData.jstatic_CITY()]))
        JR.rput(this, :state, JR.call(p_address, :jm_get, [StreetAddressData.jstatic_STATE()]))
        JR.rput(this, :code, JR.call(p_address, :jm_get, [StreetAddressData.jstatic_CODE()]))
        JR.rput(this, :country, JR.call(p_address, :jm_get, [StreetAddressData.jstatic_COUNTRY()]))
        l_def = JR.call(p_address, :jm_get, [StreetAddressData.jstatic_DEFAULT()])
        if ((l_def != nil) && (JR.call(l_def, :jm_compareTo, [StreetAddressData.jstatic_DEFAULT()]) == 0)) do
            JR.put(this, :isDefault, true)
        else
            JR.put(this, :isDefault, false)
        end
        __MODULE__.jm_log(this)
    end)
  end




  def jnew(p_name, p_street, p_city, p_state, p_code, p_country) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_street) or is_nil(p_street)) and (is_binary(p_city) or is_nil(p_city)) and (is_binary(p_state) or is_nil(p_state)) and (is_binary(p_code) or is_nil(p_code)) and (is_binary(p_country) or is_nil(p_country)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_street, p_city, p_state, p_code, p_country)
    this
  end

  def jinit(this, p_name, p_street, p_city, p_state, p_code, p_country) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_street) or is_nil(p_street)) and (is_binary(p_city) or is_nil(p_city)) and (is_binary(p_state) or is_nil(p_state)) and (is_binary(p_code) or is_nil(p_code)) and (is_binary(p_country) or is_nil(p_country)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :street, p_street)
        JR.rput(this, :city, p_city)
        JR.rput(this, :state, p_state)
        JR.rput(this, :code, p_code)
        JR.rput(this, :country, p_country)
        __MODULE__.jm_log(this)
    end)
  end



  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Created Address: \n" <> JR.str(JR.call(this, :jm_toHashMap, [])), this, "log"])
        end
    end)
  end


  def jm_setId(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :id, p_id)
    end)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_setStreet(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :street, p_value)
    end)
  end


  def jm_setCity(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :city, p_value)
    end)
  end


  def jm_setState(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :state, p_value)
    end)
  end


  def jm_setCode(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :code, p_value)
    end)
  end


  def jm_setCountry(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :country, p_value)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getStreet(this) do
    _ = this
    JR.get(this, :street)
  end


  def jm_getCity(this) do
    _ = this
    JR.get(this, :city)
  end


  def jm_getState(this) do
    _ = this
    JR.get(this, :state)
  end


  def jm_getCode(this) do
    _ = this
    JR.get(this, :code)
  end


  def jm_getCountry(this) do
    _ = this
    JR.get(this, :country)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_isDefault(this) do
    _ = this
    JR.get(this, :isDefault)
  end


  def jm_isEmpty(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
        if ((((((((((((JR.call(this, :jm_getName, []) == nil) && (JR.call(JR.call(this, :jm_getName, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) && (JR.call(this, :jm_getStreet, []) == nil)) && (JR.call(JR.call(this, :jm_getStreet, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) && (JR.call(this, :jm_getCity, []) == nil)) && (JR.call(JR.call(this, :jm_getCity, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) && (JR.call(this, :jm_getState, []) == nil)) && (JR.call(JR.call(this, :jm_getState, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) && (JR.call(this, :jm_getCode, []) == nil)) && (JR.call(JR.call(this, :jm_getCode, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) && (JR.call(this, :jm_getCountry, []) == nil)) && (JR.call(JR.call(this, :jm_getCountry, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
        if ((((((((((((JR.call(this, :jm_getName, []) == nil) || (JR.call(JR.call(this, :jm_getName, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) || (JR.call(this, :jm_getStreet, []) == nil)) || (JR.call(JR.call(this, :jm_getStreet, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) || (JR.call(this, :jm_getCity, []) == nil)) || (JR.call(JR.call(this, :jm_getCity, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) || (JR.call(this, :jm_getState, []) == nil)) || (JR.call(JR.call(this, :jm_getState, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) || (JR.call(this, :jm_getCode, []) == nil)) || (JR.call(JR.call(this, :jm_getCode, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) || (JR.call(this, :jm_getCountry, []) == nil)) || (JR.call(JR.call(this, :jm_getCountry, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) do
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Address Failed To Validate - All fields must contain data.<br></br>"])
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(this, :jm_getName, []), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Please enter a valid name"])
            JR.call(l_stringBuffer, :jm_append, ["<br></br>"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(this, :jm_getStreet, []), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Please enter a valid street"])
            JR.call(l_stringBuffer, :jm_append, ["<br></br>"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(this, :jm_getCity, []), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Please enter a valid city"])
            JR.call(l_stringBuffer, :jm_append, ["<br></br>"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(this, :jm_getState, []), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Please enter a valid state"])
            JR.call(l_stringBuffer, :jm_append, ["<br></br>"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(this, :jm_getCode, []), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Please enter a valid zipcode"])
            JR.call(l_stringBuffer, :jm_append, ["<br></br>"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(this, :jm_getCountry, []), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Please enter a valid country"])
            JR.call(l_stringBuffer, :jm_append, ["<br></br>"])
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_node = JR.call(p_document, :jm_createElement, [StreetAddressData.jstatic_FORM()])
            JR.call(l_node, :jm_appendChild, [JR.call(this, :jm_toXmlNode, [p_document])])
            throw({:jreturn, l_node})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "toValidationInfoNode", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [StreetAddressData.jstatic_ID(), JR.get(this, :id)])
        JR.call(l_hashMap, :jm_put, [StreetAddressData.jstatic_NAME(), JR.get(this, :name)])
        JR.call(l_hashMap, :jm_put, [StreetAddressData.jstatic_STREET(), JR.get(this, :street)])
        JR.call(l_hashMap, :jm_put, [StreetAddressData.jstatic_CITY(), JR.get(this, :city)])
        JR.call(l_hashMap, :jm_put, [StreetAddressData.jstatic_STATE(), JR.get(this, :state)])
        JR.call(l_hashMap, :jm_put, [StreetAddressData.jstatic_CODE(), JR.get(this, :code)])
        JR.call(l_hashMap, :jm_put, [StreetAddressData.jstatic_COUNTRY(), JR.get(this, :country)])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringUtil = StringUtil.jm_getInstance()
        l_hashMap = JR.call(this, :jm_toHashMap, [])
        l_keySet = JR.call(l_hashMap, :jm_keySet, [])
        l_keyArray = JR.call(l_keySet, :jm_toArray, [])
        l_size = JR.alength(l_keyArray)
        l_node = JR.call(p_document, :jm_createElement, [StreetAddressData.jstatic_ADDRESS()])
        (jloop_n79324 = fn jloop_n79324, l_i ->
          if (l_i < l_size) do
            l_name = JR.aget(l_keyArray, l_i)
            l_value = JR.call(l_stringUtil, :jm_getNonNull, [JR.call(l_hashMap, :jm_get, [l_name])])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, l_name, l_value)])
            jloop_n79324.(jloop_n79324, JR.int32(l_i + 1))
          end
        end
        jloop_n79324.(jloop_n79324, 0))
        throw({:jreturn, l_node})
    end)
  end
end


