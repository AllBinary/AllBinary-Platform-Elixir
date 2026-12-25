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
# package org.allbinary.business.user.modules.customer.affiliate

defmodule AffiliateUser do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: User
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_validateSession), do: WeblisketSessionInterface
  def jparam_type(:jm_updateSession), do: WeblisketSessionInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :affiliateSales, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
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
        User.jinit(this)
        AffiliateUser.jinitfields(this)
        JR.rput(this, :affiliateSales, AffiliateSales.jnew())
    end)
  end


  def jnew(p_userHashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_userHashMap)
    this
  end

  def jinit(this, p_userHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        User.jinit(this, p_userHashMap)
        AffiliateUser.jinitfields(this)
        JR.rput(this, :affiliateSales, AffiliateSales.jnew())
    end)
  end


  def jm_validateSession(this, p_weblisketSession) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(User, :jm_validateSession, [this, p_weblisketSession])
        JR.call(this, :jm_updateSession, [p_weblisketSession])
    end)
  end


  def jm_updateSession(this, p_weblisketSession) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_weblisketSession, :jm_setStoreName, [JR.call(this, :jm_getPermissions, [])])
    end)
  end


  def jm_isSessionValid(this) do
    _ = this
    JR.call(JR.get(this, :affiliateSales), :jm_isValid, [])
  end
end


