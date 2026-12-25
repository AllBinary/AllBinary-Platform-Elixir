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
# package org.allbinary.logic.system.security.licensing

defmodule AbeClientLicense do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AbeLicenseInterface]
  def jstatic_method?(:jm_hasRequiredKeys, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getKey), do: String
  def jparam_type(:jm_setSpecial), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :hashtable, nil)
    JR.put(this, :id, nil)
    JR.put(this, :servers, nil)
    JR.put(this, :special, nil)
    JR.put(this, :licenseType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_hashtable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashtable)
    this
  end

  def jinit(this, p_hashtable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        l_abeClientInformationData = AbeClientInformationData.jm_getInstance()
        l_keyValue = JR.call(p_hashtable, :jm_get, [JR.get(l_abeClientInformationData, :KEY)])
        if (l_keyValue != nil) do
            if JR.instance_of(l_keyValue, String) do
                JR.call(JR.get(this, :hashtable), :jm_put, [JR.get(l_abeClientInformationData, :KEY), l_keyValue])
            end
        end
        JR.rput(this, :id, JR.call(p_hashtable, :jm_get, [JR.get(l_abeClientInformationData, :LICENSEID)]))
        l_vector = JR.call(p_hashtable, :jm_get, [JR.get(l_abeClientInformationData, :LICENSESERVERS)])
        JR.rput(this, :servers, BasicArrayListD.jnew())
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n69329 = fn jloop_n69329, l_index ->
          if (l_index < l_size) do
            JR.call(JR.get(this, :servers), :jm_add, [JR.call(l_vector, :jm_get, [l_index])])
            jloop_n69329.(jloop_n69329, JR.int32(l_index + 1))
          end
        end
        jloop_n69329.(jloop_n69329, 0))
        l_stringUtil = StringUtil.jm_getInstance()
        __MODULE__.jm_setSpecial(this, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashtable, :jm_get, [JR.get(l_abeClientInformationData, :SPECIAL)])]))
        l_licenseTypeString = JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashtable, :jm_get, [JR.get(l_abeClientInformationData, :LICENSE_TYPE)])])
        JR.rput(this, :licenseType, JR.call(LicenseTypeFactory.jm_getInstance(), :jm_getInstance, [l_licenseTypeString]))
    end)
  end


  def jm_hasRequiredKeys(p_resultHashtable) do
    JR.method(fn ->
      _ = nil
        l_abeClientInformationData = AbeClientInformationData.jm_getInstance()
        if (((JR.call(p_resultHashtable, :jm_containsKey, [JR.get(l_abeClientInformationData, :LICENSEID)]) && JR.call(p_resultHashtable, :jm_containsKey, [JR.get(l_abeClientInformationData, :LICENSESERVERS)])) && JR.call(p_resultHashtable, :jm_containsKey, [JR.get(l_abeClientInformationData, :KEY)])) && JR.call(p_resultHashtable, :jm_containsKey, [JR.get(l_abeClientInformationData, :LICENSE_TYPE)])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_hasKey(this) do
    _ = this
    JR.call(this, :jm_isValid, [])
  end


  def jm_getKey(this, p_keyName) when (is_binary(p_keyName) or is_nil(p_keyName)) do
    _ = this
    JR.call(JR.get(this, :hashtable), :jm_get, [p_keyName])
  end


  def jm_getLicenseId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_getServers(this) do
    _ = this
    JR.get(this, :servers)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(this, :jm_getKey, [JR.get(AbeClientInformationData.jm_getInstance(), :KEY)])]) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_BREAK = "<br/>"
        JR.call(l_stringBuffer, :jm_append, ["License Id: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getLicenseId, [])])
        JR.call(l_stringBuffer, :jm_append, [l_BREAK])
        JR.call(l_stringBuffer, :jm_append, ["Is Valid: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isValid, [])])
        JR.call(l_stringBuffer, :jm_append, [l_BREAK])
        JR.call(l_stringBuffer, :jm_append, ["Keys: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :hashtable), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [l_BREAK])
        l_serverVector = JR.call(this, :jm_getServers, [])
        l_size = JR.call(l_serverVector, :jm_size, [])
        (jloop_n70945 = fn jloop_n70945, l_index ->
          if (l_index < l_size) do
            l_nextServerString = JR.call(l_serverVector, :jm_get, [l_index])
            JR.call(l_stringBuffer, :jm_append, ["Server: "])
            JR.call(l_stringBuffer, :jm_append, [l_nextServerString])
            JR.call(l_stringBuffer, :jm_append, [l_BREAK])
            jloop_n70945.(jloop_n70945, JR.int32(l_index + 1))
          end
        end
        jloop_n70945.(jloop_n70945, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_setSpecial(this, p_special) when (is_binary(p_special) or is_nil(p_special)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special, p_special)
    end)
  end


  def jm_getSpecial(this) do
    _ = this
    JR.get(this, :special)
  end


  def jm_getLicenseType(this) do
    _ = this
    JR.get(this, :licenseType)
  end
end


