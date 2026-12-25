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
# package org.allbinary.logic.communication.http.request.session

defmodule WeblisketSessionData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_INVALIDATESESSION(), do: "SESSION_INVALIDATE_SESSION"
  def jstatic_set_INVALIDATESESSION(value), do: JR.static_put(__MODULE__, :INVALIDATESESSION, value)
def jstatic_ATTEMPTS(), do: "SESSION_ATTEMPTS"
  def jstatic_set_ATTEMPTS(value), do: JR.static_put(__MODULE__, :ATTEMPTS, value)
def jstatic_TIMEOUT(), do: "SESSION_TIMEOUT"
  def jstatic_set_TIMEOUT(value), do: JR.static_put(__MODULE__, :TIMEOUT, value)
def jstatic_REMOVABLEUSERNAME(), do: "SESSION_REMOVABLE_USER_NAME"
  def jstatic_set_REMOVABLEUSERNAME(value), do: JR.static_put(__MODULE__, :REMOVABLEUSERNAME, value)
def jstatic_REMOVABLEPASSWORD(), do: "SESSION_REMOVABLE_PASSWORD"
  def jstatic_set_REMOVABLEPASSWORD(value), do: JR.static_put(__MODULE__, :REMOVABLEPASSWORD, value)
def jstatic_REMOVABLENEWPASSWORD(), do: "SESSION_REMOVABLE_NEW_PASSWORD"
  def jstatic_set_REMOVABLENEWPASSWORD(value), do: JR.static_put(__MODULE__, :REMOVABLENEWPASSWORD, value)
def jstatic_REMOVABLEREENTERNEWPASSWORD(), do: "SESSION_REMOVABLE_REENTER_NEW_PASSWORD"
  def jstatic_set_REMOVABLEREENTERNEWPASSWORD(value), do: JR.static_put(__MODULE__, :REMOVABLEREENTERNEWPASSWORD, value)
def jstatic_AUTHENTICATED(), do: "SESSION_AUTHENTICATED"
  def jstatic_set_AUTHENTICATED(value), do: JR.static_put(__MODULE__, :AUTHENTICATED, value)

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
end


