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
# package org.allbinary.business.user.modules

defmodule User do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [UserInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFormData), do: J.HashMap
  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setPrefixName), do: String
  def jparam_type(:jm_setFirstName), do: String
  def jparam_type(:jm_setLastName), do: String
  def jparam_type(:jm_setMiddleName), do: String
  def jparam_type(:jm_setSuffixName), do: String
  def jparam_type(:jm_setCompany), do: String
  def jparam_type(:jm_setPositionAtCompany), do: String
  def jparam_type(:jm_setMainEmail), do: String
  def jparam_type(:jm_setSecondaryEmail), do: String
  def jparam_type(:jm_setHomePhone), do: String
  def jparam_type(:jm_setCellPhone), do: String
  def jparam_type(:jm_setWorkPhone), do: String
  def jparam_type(:jm_setOtherContact), do: String
  def jparam_type(:jm_setElectronicContact), do: String
  def jparam_type(:jm_setFax), do: String
  def jparam_type(:jm_setRole), do: UserRole
  def jparam_type(:jm_setPermissions), do: String
  def jparam_type(:jm_setEncryption), do: String
  def jparam_type(:jm_setSecret), do: String
  def jparam_type(:jm_setPassword), do: String
  def jparam_type(:jm_setEnable), do: String
  def jparam_type(:jm_validateSession), do: WeblisketSessionInterface
  def jparam_type(:jm_updateSession), do: WeblisketSessionInterface
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(:jm_setUserConfigurationInterface), do: UserConfigurationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :userName, nil)
    JR.put(this, :prefixName, nil)
    JR.put(this, :firstName, nil)
    JR.put(this, :lastName, nil)
    JR.put(this, :middleName, nil)
    JR.put(this, :suffixName, nil)
    JR.put(this, :company, nil)
    JR.put(this, :positionAtCompany, nil)
    JR.put(this, :mainEmail, nil)
    JR.put(this, :secondaryEmail, nil)
    JR.put(this, :homePhone, nil)
    JR.put(this, :cellPhone, nil)
    JR.put(this, :workPhone, nil)
    JR.put(this, :otherContact, nil)
    JR.put(this, :electronicDevice, nil)
    JR.put(this, :fax, nil)
    JR.put(this, :role, nil)
    JR.put(this, :encryption, nil)
    JR.put(this, :secret, nil)
    JR.put(this, :password, nil)
    JR.put(this, :enable, nil)
    JR.put(this, :permissions, nil)
    JR.put(this, :userConfigurationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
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
        JR.rput(this, :userConfigurationInterface, UserConfigurationInterfaceFactory.jm_getInstance())
        JR.rput(this, :password, Password.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
    end)
  end


  def jnew(p_request) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_request)
    this
  end

  def jinit(this, p_request) do
    cond do
      JR.instance_of(p_request, HttpServletRequest) -> jctor_N76754(this, p_request)
      true -> jctor_N76917(this, p_request)
    end
  end
  def jctors_1(), do: [{:jctor_N76754, [HttpServletRequest]}, {:jctor_N76917, [J.HashMap]}]


  def jctor_N76754(this, p_request) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_getFormData, [JR.call(RequestParams.jnew(p_request), :jm_toHashMap, [])])
        JR.rput(this, :userConfigurationInterface, UserConfigurationInterfaceFactory.jm_getInstance(JR.call(this, :jm_getRole, [])))
    end)
  end

  def jctor_N76917(this, p_userHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_getFormData, [p_userHashMap])
        JR.rput(this, :userConfigurationInterface, UserConfigurationInterfaceFactory.jm_getInstance(JR.call(this, :jm_getRole, [])))
    end)
  end



  def jm_getFormData(this, p_userHashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :userName, JR.call(UserName.jnew(p_userHashMap), :jm_get, []))
        l_stringUtil = StringUtil.jm_getInstance()
        JR.lset(f, :passwordString, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_PASSWORD()])]))
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if (JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.get(this, :userName)]) && JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.lget(f, :passwordString)])) do
            JR.rput(this, :userName, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [WeblisketSessionData.jstatic_REMOVABLEUSERNAME()])]))
            JR.lset(f, :passwordString, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [WeblisketSessionData.jstatic_REMOVABLEPASSWORD()])]))
        end
        l_encryption = JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :ENCRYPTION)])])
        l_secret = JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_SECRET()])])
        JR.rput(this, :password, Password.jnew(JR.lget(f, :passwordString)))
        JR.rput(this, :prefixName, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_PREFIXNAME()])]))
        JR.rput(this, :firstName, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_FIRSTNAME()])]))
        JR.rput(this, :lastName, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_LASTNAME()])]))
        JR.rput(this, :middleName, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_MIDDLENAME()])]))
        JR.rput(this, :suffixName, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_SUFFIXNAME()])]))
        JR.rput(this, :company, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_COMPANY()])]))
        JR.rput(this, :positionAtCompany, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_POSITIONATCOMPANY()])]))
        JR.rput(this, :mainEmail, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_MAINEMAIL()])]))
        JR.rput(this, :secondaryEmail, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_SECONDARYEMAIL()])]))
        JR.rput(this, :homePhone, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_HOMEPHONE()])]))
        JR.rput(this, :cellPhone, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_CELLPHONE()])]))
        JR.rput(this, :workPhone, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_WORKPHONE()])]))
        JR.rput(this, :otherContact, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_OTHERCONTACT()])]))
        JR.rput(this, :electronicDevice, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_ELECTRONICDEVICE()])]))
        JR.rput(this, :fax, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_FAX()])]))
        JR.rput(this, :role, UserRoleB.jm_getRole(JR.call(p_userHashMap, :jm_get, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, [])])))
        JR.rput(this, :permissions, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [UserData.jstatic_PERMISSIONS()])]))
        if (!JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.get(this, :permissions)]) && (JR.call(JR.get(this, :permissions), :jm_compareTo, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]) == 0)) do
            JR.rput(this, :permissions, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])]))
        else
            if (JR.get(this, :permissions) == nil) do
            JR.rput(this, :permissions, "No Permissions")
        end
        end
        JR.rput(this, :enable, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_userHashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :ENABLE)])]))
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :valid, true)
            if !JR.call(JR.call(UserName.jm_getInstance(), :jm_isValid, [JR.get(this, :userName)]), :jm_booleanValue, []) do
                JR.lset(f, :valid, false)
            end
            if !JR.call(JR.call(JR.get(this, :password), :jm_isValid, []), :jm_booleanValue, []) do
                JR.lset(f, :valid, false)
            end
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :firstName), 1, UserData.jstatic_MAXLEN()]) do
                JR.lset(f, :valid, false)
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :lastName), 1, UserData.jstatic_MAXLEN()]) do
                JR.lset(f, :valid, false)
            end
            if (!JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :mainEmail), 1, UserData.jstatic_MAXLEN()]) || (JR.index_of(JR.get(this, :mainEmail), "@") == -1)) do
                JR.lset(f, :valid, false)
            end
            throw({:jreturn, JR.lget(f, :valid)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VALIDATIONERROR)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate form", this, JR.get(l_commonStrings, :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [UserName.jm_getValidationInfo(JR.get(this, :userName))])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :password), :jm_getValidationInfo, [])])
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :firstName), 1, UserData.jstatic_MAXLEN()]) do
                JR.call(l_stringBuffer, :jm_append, ["Please enter a valid First Name.<br />"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :lastName), 1, UserData.jstatic_MAXLEN()]) do
                JR.call(l_stringBuffer, :jm_append, ["Please enter a valid Last Name.<br />"])
            end
            if (!JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :mainEmail), 1, UserData.jstatic_MAXLEN()]) || (JR.index_of(JR.get(this, :mainEmail), "@") == -1)) do
                JR.call(l_stringBuffer, :jm_append, ["Please enter a valid email address.<br />"])
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate validation error info", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Validating Form"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userName, p_value)
    end)
  end


  def jm_setPrefixName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :prefixName, p_value)
    end)
  end


  def jm_setFirstName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :firstName, p_value)
    end)
  end


  def jm_setLastName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :lastName, p_value)
    end)
  end


  def jm_setMiddleName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :middleName, p_value)
    end)
  end


  def jm_setSuffixName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :suffixName, p_value)
    end)
  end


  def jm_setCompany(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :company, p_value)
    end)
  end


  def jm_setPositionAtCompany(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :positionAtCompany, p_value)
    end)
  end


  def jm_setMainEmail(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :mainEmail, p_value)
    end)
  end


  def jm_setSecondaryEmail(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :secondaryEmail, p_value)
    end)
  end


  def jm_setHomePhone(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :homePhone, p_value)
    end)
  end


  def jm_setCellPhone(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :cellPhone, p_value)
    end)
  end


  def jm_setWorkPhone(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :workPhone, p_value)
    end)
  end


  def jm_setOtherContact(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :otherContact, p_value)
    end)
  end


  def jm_setElectronicContact(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :electronicDevice, p_value)
    end)
  end


  def jm_setFax(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :fax, p_value)
    end)
  end


  def jm_setRole(this, p_role) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :role, p_role)
    end)
  end


  def jm_setPermissions(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :permissions, p_value)
    end)
  end


  def jm_setEncryption(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :encryption, p_value)
    end)
  end


  def jm_setSecret(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :secret, p_value)
    end)
  end


  def jm_setPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :password), :jm_set, [p_value])
    end)
  end


  def jm_enable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setEnable, ["Yes"])
    end)
  end


  def jm_disable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setEnable, ["No"])
    end)
  end


  def jm_setEnable(this, p_enable) when (is_binary(p_enable) or is_nil(p_enable)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :enable, p_enable)
    end)
  end


  def jm_getUserName(this) do
    _ = this
    JR.get(this, :userName)
  end


  def jm_getPrefixName(this) do
    _ = this
    JR.get(this, :prefixName)
  end


  def jm_getFirstName(this) do
    _ = this
    JR.get(this, :firstName)
  end


  def jm_getLastName(this) do
    _ = this
    JR.get(this, :lastName)
  end


  def jm_getMiddleName(this) do
    _ = this
    JR.get(this, :middleName)
  end


  def jm_getSuffixName(this) do
    _ = this
    JR.get(this, :suffixName)
  end


  def jm_getCompany(this) do
    _ = this
    JR.get(this, :company)
  end


  def jm_getPositionAtCompany(this) do
    _ = this
    JR.get(this, :positionAtCompany)
  end


  def jm_getMainEmail(this) do
    _ = this
    JR.get(this, :mainEmail)
  end


  def jm_getSecondaryEmail(this) do
    _ = this
    JR.get(this, :secondaryEmail)
  end


  def jm_getHomePhone(this) do
    _ = this
    JR.get(this, :homePhone)
  end


  def jm_getCellPhone(this) do
    _ = this
    JR.get(this, :cellPhone)
  end


  def jm_getWorkPhone(this) do
    _ = this
    JR.get(this, :workPhone)
  end


  def jm_getOtherContact(this) do
    _ = this
    JR.get(this, :otherContact)
  end


  def jm_getElectronicContact(this) do
    _ = this
    JR.get(this, :electronicDevice)
  end


  def jm_getFax(this) do
    _ = this
    JR.get(this, :fax)
  end


  def jm_getRole(this) do
    _ = this
    JR.get(this, :role)
  end


  def jm_getPermissions(this) do
    _ = this
    JR.get(this, :permissions)
  end


  def jm_getEncryption(this) do
    _ = this
    JR.get(this, :encryption)
  end


  def jm_getSecret(this) do
    _ = this
    JR.get(this, :secret)
  end


  def jm_getPassword(this) do
    _ = this
    JR.call(JR.get(this, :password), :jm_get, [])
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_values = BasicArrayListD.jnew()
        JR.call(l_values, :jm_add, [JR.get(this, :userName)])
        JR.call(l_values, :jm_add, [JR.get(this, :prefixName)])
        JR.call(l_values, :jm_add, [JR.get(this, :firstName)])
        JR.call(l_values, :jm_add, [JR.get(this, :lastName)])
        JR.call(l_values, :jm_add, [JR.get(this, :middleName)])
        JR.call(l_values, :jm_add, [JR.get(this, :suffixName)])
        JR.call(l_values, :jm_add, [JR.get(this, :company)])
        JR.call(l_values, :jm_add, [JR.get(this, :positionAtCompany)])
        JR.call(l_values, :jm_add, [JR.get(this, :mainEmail)])
        JR.call(l_values, :jm_add, [JR.get(this, :secondaryEmail)])
        JR.call(l_values, :jm_add, [JR.get(this, :homePhone)])
        JR.call(l_values, :jm_add, [JR.get(this, :cellPhone)])
        JR.call(l_values, :jm_add, [JR.get(this, :workPhone)])
        JR.call(l_values, :jm_add, [JR.get(this, :otherContact)])
        JR.call(l_values, :jm_add, [JR.get(this, :electronicDevice)])
        JR.call(l_values, :jm_add, [JR.get(this, :fax)])
        JR.call(l_values, :jm_add, [JR.call(JR.call(this, :jm_getRole, []), :jm_toString, [])])
        l_userConfigurationDomDocumentMapping = UserConfigurationDomDocumentMapping.jnew(JR.call(this, :jm_getUserConfigurationInterface, []))
        JR.call(l_values, :jm_add, [JR.call(l_userConfigurationDomDocumentMapping, :jm_toDomDocumentString, [])])
        JR.call(l_values, :jm_add, [JR.get(this, :permissions)])
        JR.call(l_values, :jm_addAllList, [JR.call(JR.get(this, :password), :jm_toVector, [JR.get(this, :secret)])])
        JR.call(l_values, :jm_add, [JR.get(this, :enable)])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_values, :jm_add, [l_time])
        JR.call(l_values, :jm_add, [l_time])
        throw({:jreturn, l_values})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_values = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_values, :jm_put, [UserData.jstatic_USERNAME(), JR.get(this, :userName)])
        JR.call(l_values, :jm_put, [UserData.jstatic_PREFIXNAME(), JR.get(this, :prefixName)])
        JR.call(l_values, :jm_put, [UserData.jstatic_FIRSTNAME(), JR.get(this, :firstName)])
        JR.call(l_values, :jm_put, [UserData.jstatic_LASTNAME(), JR.get(this, :lastName)])
        JR.call(l_values, :jm_put, [UserData.jstatic_MIDDLENAME(), JR.get(this, :middleName)])
        JR.call(l_values, :jm_put, [UserData.jstatic_SUFFIXNAME(), JR.get(this, :suffixName)])
        JR.call(l_values, :jm_put, [UserData.jstatic_COMPANY(), JR.get(this, :company)])
        JR.call(l_values, :jm_put, [UserData.jstatic_POSITIONATCOMPANY(), JR.get(this, :positionAtCompany)])
        JR.call(l_values, :jm_put, [UserData.jstatic_MAINEMAIL(), JR.get(this, :mainEmail)])
        JR.call(l_values, :jm_put, [UserData.jstatic_SECONDARYEMAIL(), JR.get(this, :secondaryEmail)])
        JR.call(l_values, :jm_put, [UserData.jstatic_HOMEPHONE(), JR.get(this, :homePhone)])
        JR.call(l_values, :jm_put, [UserData.jstatic_CELLPHONE(), JR.get(this, :cellPhone)])
        JR.call(l_values, :jm_put, [UserData.jstatic_WORKPHONE(), JR.get(this, :workPhone)])
        JR.call(l_values, :jm_put, [UserData.jstatic_OTHERCONTACT(), JR.get(this, :otherContact)])
        JR.call(l_values, :jm_put, [UserData.jstatic_ELECTRONICDEVICE(), JR.get(this, :electronicDevice)])
        JR.call(l_values, :jm_put, [UserData.jstatic_FAX(), JR.get(this, :fax)])
        if (JR.call(this, :jm_getRole, []) != nil) do
            JR.call(l_values, :jm_put, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, []), JR.call(JR.call(this, :jm_getRole, []), :jm_toString, [])])
        end
        l_userConfigurationDomDocumentMapping = UserConfigurationDomDocumentMapping.jnew(JR.call(this, :jm_getUserConfigurationInterface, []))
        JR.call(l_values, :jm_put, [UserData.jstatic_CONFIGURATION(), JR.call(l_userConfigurationDomDocumentMapping, :jm_toDomDocumentString, [])])
        JR.call(l_values, :jm_put, [UserData.jstatic_PERMISSIONS(), JR.get(this, :permissions)])
        JR.call(l_values, :jm_putAll, [JR.call(JR.get(this, :password), :jm_toHashMap, [JR.get(this, :secret)])])
        JR.call(l_values, :jm_put, [JR.get(EntryData.jm_getInstance(), :ENABLE), JR.get(this, :enable)])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_values, :jm_put, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), l_time])
        throw({:jreturn, l_values})
    end)
  end


  def jm_toPasswordHashMap(this) do
    _ = this
    JR.call(JR.get(this, :password), :jm_toHashMap, [JR.get(this, :secret)])
  end


  def jm_validateSession(this, p_weblisketSession) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_weblisketSession, :jm_setAuthenticated, [])
        JR.call(p_weblisketSession, :jm_setRole, [JR.call(this, :jm_getRole, [])])
        JR.call(p_weblisketSession, :jm_setUserName, [JR.call(this, :jm_getUserName, [])])
    end)
  end


  def jm_updateSession(this, p_weblisketSession) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isSessionValid(this) do
    _ = this
    true
  end


  def jm_getKey(this) do
    _ = this
    JR.get(this, :userName)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_getUserConfigurationInterface(this) do
    _ = this
    JR.get(this, :userConfigurationInterface)
  end


  def jm_setUserConfigurationInterface(this, p_userConfigurationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userConfigurationInterface, p_userConfigurationInterface)
    end)
  end
end


