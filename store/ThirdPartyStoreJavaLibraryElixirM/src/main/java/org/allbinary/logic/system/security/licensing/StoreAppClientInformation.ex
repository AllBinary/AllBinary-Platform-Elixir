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

defmodule StoreAppClientInformation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbeClientInformation
  def jinterfaces(), do: [LongArrayIdentifierInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :longArrayIdentifier, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_name, p_version, p_specialName, p_shortName, p_longArrayIdentifier) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_version) or is_nil(p_version)) and (is_binary(p_specialName) or is_nil(p_specialName)) and (is_binary(p_shortName) or is_nil(p_shortName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_version, p_specialName, p_shortName, p_longArrayIdentifier)
    this
  end

  def jinit(this, p_name, p_version, p_specialName, p_shortName, p_longArrayIdentifier) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_version) or is_nil(p_version)) and (is_binary(p_specialName) or is_nil(p_specialName)) and (is_binary(p_shortName) or is_nil(p_shortName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbeClientInformation.jinit(this, p_name, p_version, p_specialName, p_shortName)
        StoreAppClientInformation.jinitfields(this)
        JR.rput(this, :longArrayIdentifier, p_longArrayIdentifier)
    end)
  end


  def jm_getLongArrayIdentifier(this) do
    _ = this
    JR.get(this, :longArrayIdentifier)
  end
end


