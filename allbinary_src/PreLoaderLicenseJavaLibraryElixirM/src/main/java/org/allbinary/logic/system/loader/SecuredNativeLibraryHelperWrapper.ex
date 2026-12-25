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
# package org.allbinary.logic.system.loader

defmodule SecuredNativeLibraryHelperWrapper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: NativeLibraryHelperWrapper
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_unlock), do: AbeClientInformationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :securedNativeLibraryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_securedNativeLibraryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_securedNativeLibraryInterface)
    this
  end

  def jinit(this, p_securedNativeLibraryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        NativeLibraryHelperWrapper.jinit(this, JR.call(p_securedNativeLibraryInterface, :jm_getLibraryName, []))
        SecuredNativeLibraryHelperWrapper.jinitfields(this)
        JR.rput(this, :securedNativeLibraryInterface, p_securedNativeLibraryInterface)
    end)
  end


  def jm_unlock(this, p_abeClientInformation) do
    _ = this
    JR.call(JR.get(this, :securedNativeLibraryInterface), :jm_unlock, [JR.call(AbKeys.jm_getInstance(), :jm_getKey, [p_abeClientInformation, JR.call(JR.get(this, :securedNativeLibraryInterface), :jm_getName, [])])])
  end
end


