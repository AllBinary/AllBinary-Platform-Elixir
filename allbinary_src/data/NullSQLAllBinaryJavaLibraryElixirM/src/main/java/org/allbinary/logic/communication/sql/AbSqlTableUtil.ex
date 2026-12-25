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
# package org.allbinary.logic.communication.sql

defmodule AbSqlTableUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_backupTable), do: AbSqlTable
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AbSqlTableUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :TABLE_LABEL, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :sqlStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TABLE_LABEL, "Table: ")
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :sqlStrings, SqlStrings.jm_getInstance())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbSqlTableUtil.jstatic_instance()
  end


  def jm_backupTable(this, p_abSqlTable) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_tableName = JR.call(p_abSqlTable, :jm_getTableName, [])
        throw({:jreturn, JR.str(JR.get(this, :TABLE_LABEL)) <> JR.str(l_tableName) <> " Backup Failed"})
    end)
  end


  def jm_restoreTable(this, p_abSqlTable, p_portion) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_tableName = JR.call(p_abSqlTable, :jm_getTableName, [])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :TABLE_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [l_tableName])
        JR.call(l_stringBuffer, :jm_append, [" Restoration Failed"])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


