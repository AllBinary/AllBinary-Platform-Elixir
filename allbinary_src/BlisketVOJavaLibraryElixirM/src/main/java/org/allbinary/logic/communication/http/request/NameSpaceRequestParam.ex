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
# package org.allbinary.logic.communication.http.request

defmodule NameSpaceRequestParam do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_generatePackagePropertiesHashMap), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :nameSpaceVector, nil)
    JR.put(this, :nameSpacePropertiesHashMap, nil)
    JR.put(this, :value, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_nameSpace, p_value) when (is_binary(p_nameSpace) or is_nil(p_nameSpace)) and (is_binary(p_value) or is_nil(p_value)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_nameSpace, p_value)
    this
  end

  def jinit(this, p_nameSpace, p_value) when (is_binary(p_nameSpace) or is_nil(p_nameSpace)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :nameSpaceVector, BasicArrayListD.jnew())
        JR.rput(this, :nameSpacePropertiesHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        JR.rput(this, :value, p_value)
        l_beginIndex = JR.index_of(p_nameSpace, NameSpaceRequestParamData.jstatic_NAME())
        if (l_beginIndex < 0) do
            throw({:jexception, JR.exception("Exception", "Not a NameSpaceRequest")})
        end
        l_packages = JR.substring(p_nameSpace, JR.int32(JR.int32(l_beginIndex + JR.call(NameSpaceRequestParamData.jstatic_NAME(), :jm_length, [])) + JR.call(NameSpaceRequestParamData.jstatic_SEP(), :jm_length, [])))
        l_sepTokenizer = Tokenizer.jnew(NameSpaceRequestParamData.jstatic_SEP())
        l_nameSpaceWithPropertiesVector = JR.call(l_sepTokenizer, :jm_getTokensFromString, [l_packages, BasicArrayListD.jnew()])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["\nSep Tokens: " <> JR.str(JR.call(l_nameSpaceWithPropertiesVector, :jm_toString, [])), this, "NameSpaceRequestParam()"])
        end
        l_nameSpaceAndPropertiesTokenizer = Tokenizer.jnew(NameSpaceRequestParamData.jstatic_PROPERTIES())
        JR.lset(f, :packageIndex, 0)
        l_list = BasicArrayListD.jnew()
        JR.lset(f, :index, 0)
        l_size = JR.call(l_nameSpaceWithPropertiesVector, :jm_size, [])
        JR.jwhile(fn -> (JR.lget(f, :index) < l_size) end, fn ->
            l_nameSpaceWithProperties = JR.call(l_nameSpaceWithPropertiesVector, :jm_get, [JR.lpostinc(f, :index, 1, :int32)])
            JR.call(l_list, :jm_clear, [])
            l_nameSpaceAndPropertiesVector = JR.call(l_nameSpaceAndPropertiesTokenizer, :jm_getTokensFromString, [l_nameSpaceWithProperties, l_list])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["\nPackageName and PackageName Properties Tokens: " <> JR.str(JR.call(l_nameSpaceAndPropertiesVector, :jm_toString, [])), this, "NameSpaceRequestParam()"])
            end
            if (JR.call(l_nameSpaceAndPropertiesVector, :jm_size, []) > 0) do
                l_packageName = JR.call(l_nameSpaceAndPropertiesVector, :jm_get, [0])
                if (l_packageName == nil) do
                    throw({:jexception, JR.exception("Exception", "Package Name Is Null")})
                end
                JR.call(JR.get(this, :nameSpaceVector), :jm_add, [l_packageName])
                if (JR.call(l_nameSpaceAndPropertiesVector, :jm_size, []) > 1) do
                    l_properties = JR.call(l_nameSpaceAndPropertiesVector, :jm_get, [1])
                    l_packagePropertiesHashMap = __MODULE__.jm_generatePackagePropertiesHashMap(this, l_properties)
                    JR.call(JR.get(this, :nameSpacePropertiesHashMap), :jm_put, [JR.str(JR.lget(f, :packageIndex)), l_packagePropertiesHashMap])
                end
                JR.lpostinc(f, :packageIndex, 1, :int32)
            end
        end)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["NameSpace: " <> JR.str(JR.call(JR.get(this, :nameSpaceVector), :jm_toString, [])), this, "NameSpaceRequestParam()"])
        end
    end)
  end


  def jm_getPackages(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["NameSpace: " <> JR.str(JR.call(JR.get(this, :nameSpaceVector), :jm_toString, [])), this, "getPackages()"])
        end
        throw({:jreturn, JR.get(this, :nameSpaceVector)})
    end)
  end


  def jm_getPackageProperties(this, p_packageIndex) when is_integer(p_packageIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :packagePropertiesHashMap, JR.call(JR.get(this, :nameSpacePropertiesHashMap), :jm_get, [JR.str(p_packageIndex)]))
        if (JR.lget(f, :packagePropertiesHashMap) == nil) do
            JR.lset(f, :packagePropertiesHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Package Properties: " <> JR.str(JR.call(JR.lget(f, :packagePropertiesHashMap), :jm_toString, [])), this, "getPackagesProperties()"])
        end
        throw({:jreturn, JR.lget(f, :packagePropertiesHashMap)})
    end)
  end


  def jm_getValue(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["\nValue: " <> JR.str(JR.get(this, :value)), this, "getValue()"])
        end
        throw({:jreturn, JR.get(this, :value)})
    end)
  end


  def jm_generatePackagePropertiesHashMap(this, p_properties) when (is_binary(p_properties) or is_nil(p_properties)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_propertiesTokenizer = Tokenizer.jnew(NameSpaceRequestParamData.jstatic_PROPERTIESSEPARATOR())
        l_packagePropertiesHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_propertyVector = JR.call(l_propertiesTokenizer, :jm_getTokensFromString, [p_properties, BasicArrayListD.jnew()])
        l_list = BasicArrayListD.jnew()
        l_propertyTokenizer = Tokenizer.jnew(JR.get(HtmlNameMathData.jm_getInstance(), :EQUALS))
        l_index = 0
        l_size = JR.call(l_propertyVector, :jm_size, [])
        JR.jwhile(fn -> (l_index < l_size) end, fn ->
            l_property = JR.call(l_propertyVector, :jm_get, [l_index])
            JR.call(l_list, :jm_clear, [])
            l_propertyNameValueVector = JR.call(l_propertyTokenizer, :jm_getTokensFromString, [l_property, l_list])
            JR.lset(f, :index2, 0)
            JR.jwhile(fn -> (JR.lget(f, :index2) < JR.call(l_propertyNameValueVector, :jm_size, [])) end, fn ->
                l_propertyName = JR.call(l_propertyNameValueVector, :jm_get, [JR.lpostinc(f, :index2, 1, :int32)])
                if (JR.call(l_propertyNameValueVector, :jm_size, []) > 1) do
                    l_propertyValue = JR.call(l_propertyNameValueVector, :jm_get, [JR.lpostinc(f, :index2, 1, :int32)])
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["\nProperty Name: " <> JR.str(l_propertyName) <> "\nProperty Value: " <> JR.str(l_propertyValue), this, "generatePackagePropertiesHashMap()"])
                    end
                    JR.call(l_packagePropertiesHashMap, :jm_put, [l_propertyName, l_propertyValue])
                else
                    JR.call(l_packagePropertiesHashMap, :jm_put, [l_propertyName, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
                end
            end)
        end)
        throw({:jreturn, l_packagePropertiesHashMap})
    end)
  end
end


