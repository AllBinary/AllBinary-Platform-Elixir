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
# package org.allbinary.business.init.db

#import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
defmodule DbInitInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DbConnectionInfo
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_initFileName, p_read) when (is_binary(p_initFileName) or is_nil(p_initFileName)) and is_boolean(p_read) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_initFileName, p_read)
    this
  end

  def jinit(this, p_initFileName, p_read) when (is_binary(p_initFileName) or is_nil(p_initFileName)) and is_boolean(p_read) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        DbConnectionInfo.jinit(this)
        DbInitInfo.jinitfields(this)
    end)
  end


  def jm_getUrl(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_url = JR.scall(DbConnectionInfo, :jm_getUrl, [this])
        PreLogUtil.jm_put("Url: " <> JR.str(l_url), this, "getUrl")
        throw({:jreturn, l_url})
    end)
  end


  def jm_write(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_load(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setHasRead(this, p_value) when is_boolean(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setHasRead(this, a1), do: JR.scall(DbConnectionInfo, :jm_setHasRead, [this, a1])
end


