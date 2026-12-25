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

defmodule StaticPagesDbInitInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DbInitInfo
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_INITFILE(), do: "staticpagesbinitdata.dat"
  def jstatic_set_INITFILE(value), do: JR.static_put(__MODULE__, :INITFILE, value)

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
        DbInitInfo.jinit(this, StaticPagesDbInitInfo.jstatic_INITFILE(), true)
        StaticPagesDbInitInfo.jinitfields(this)
    end)
  end


  def jnew(p_read) when is_boolean(p_read) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_read)
    this
  end

  def jinit(this, p_read) when is_boolean(p_read) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        DbInitInfo.jinit(this, StaticPagesDbInitInfo.jstatic_INITFILE(), p_read)
        StaticPagesDbInitInfo.jinitfields(this)
    end)
  end
end


