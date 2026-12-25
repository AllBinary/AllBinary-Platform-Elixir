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

defmodule MobileClientInformation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbeClientInformation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_DESC(), do: "Mobile"
  def jstatic_set_DESC(value), do: JR.static_put(__MODULE__, :DESC, value)
def jstatic_ANDROID_DESC(), do: JR.static_get(__MODULE__, :ANDROID_DESC, fn -> nil end)
  def jstatic_set_ANDROID_DESC(value), do: JR.static_put(__MODULE__, :ANDROID_DESC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ANDROID_DESC, fn -> jstatic_set_ANDROID_DESC("Android" <> JR.str(MobileClientInformation.jstatic_DESC())) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_name, p_version, p_specialName, p_shortName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_version) or is_nil(p_version)) and (is_binary(p_specialName) or is_nil(p_specialName)) and (is_binary(p_shortName) or is_nil(p_shortName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_version, p_specialName, p_shortName)
    this
  end

  def jinit(this, p_name, p_version, p_specialName, p_shortName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_version) or is_nil(p_version)) and (is_binary(p_specialName) or is_nil(p_specialName)) and (is_binary(p_shortName) or is_nil(p_shortName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbeClientInformation.jinit(this, p_name, p_version, JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_specialName]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.call(PartnerIdentifierFileUtil.jm_getInstance(), :jm_get, [])]), :jm_toString, []), p_shortName)
        MobileClientInformation.jinitfields(this)
        l_string = JR.call(this, :jm_getSpecialName, [])
        l_number = JR.substring(l_string, JR.int32(JR.string_length(l_string) - 1))
        if (J.Integer.jm_getInteger(l_number) == nil) do
            JR.call(this, :jm_setHardSale, [false])
        end
        l_commonStrings = CommonStrings.jm_getInstance()
        if JR.call(this, :jm_isHardSale, []) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Use Hard Coded Selling", this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Don't Use Hard Coded Selling", this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        end
    end)
  end


  def jm_toHashtable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashtable = JR.scall(AbeClientInformation, :jm_toHashtable, [this])
        l_registrationConfiguration = RegistrationConfiguration.jm_getInstance()
        JR.call(l_hashtable, :jm_put, [JR.get(l_registrationConfiguration, :NAME), JR.call(l_registrationConfiguration, :jm_getRegistrationCode, [])])
        throw({:jreturn, l_hashtable})
    end)
  end
end


