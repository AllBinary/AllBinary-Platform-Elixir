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
# package org.allbinary.business.installer

defmodule InitializerData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(InitializerData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :DBUSER, nil)
    JR.put(this, :DBPASSWORD, nil)
    JR.put(this, :ADMINJDBCDRIVER, nil)
    JR.put(this, :ADMINSCHEMA, nil)
    JR.put(this, :ADMINSERVER, nil)
    JR.put(this, :ADMINPORT, nil)
    JR.put(this, :CUSTOMERJDBCDRIVER, nil)
    JR.put(this, :CUSTOMERNAME, nil)
    JR.put(this, :CUSTOMERUSERNAME, nil)
    JR.put(this, :CUSTOMERPASSWORD, nil)
    JR.put(this, :CUSTOMERSCHEMA, nil)
    JR.put(this, :CUSTOMERSERVER, nil)
    JR.put(this, :CUSTOMERPORT, nil)
    JR.put(this, :HISTORYJDBCDRIVER, nil)
    JR.put(this, :HISTORYNAME, nil)
    JR.put(this, :HISTORYUSERNAME, nil)
    JR.put(this, :HISTORYPASSWORD, nil)
    JR.put(this, :HISTORYSCHEMA, nil)
    JR.put(this, :HISTORYSERVER, nil)
    JR.put(this, :HISTORYPORT, nil)
    JR.put(this, :LOGJDBCDRIVER, nil)
    JR.put(this, :LOGNAME, nil)
    JR.put(this, :LOGUSERNAME, nil)
    JR.put(this, :LOGPASSWORD, nil)
    JR.put(this, :LOGSCHEMA, nil)
    JR.put(this, :LOGSERVER, nil)
    JR.put(this, :LOGPORT, nil)
    JR.put(this, :INVENTORYJDBCDRIVER, nil)
    JR.put(this, :INVENTORYNAME, nil)
    JR.put(this, :INVENTORYUSERNAME, nil)
    JR.put(this, :INVENTORYPASSWORD, nil)
    JR.put(this, :INVENTORYSCHEMA, nil)
    JR.put(this, :INVENTORYSERVER, nil)
    JR.put(this, :INVENTORYPORT, nil)
    JR.put(this, :STATICPAGESJDBCDRIVER, nil)
    JR.put(this, :STATICPAGESNAME, nil)
    JR.put(this, :STATICPAGESUSERNAME, nil)
    JR.put(this, :STATICPAGESPASSWORD, nil)
    JR.put(this, :STATICPAGESSCHEMA, nil)
    JR.put(this, :STATICPAGESSERVER, nil)
    JR.put(this, :STATICPAGESPORT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :DBUSER, "DBUSER")
        JR.rput(this, :DBPASSWORD, "DBPASSWORD")
        JR.rput(this, :ADMINJDBCDRIVER, "ADMIN_JDBCDRIVER")
        JR.rput(this, :ADMINSCHEMA, "ADMINSCHEMA")
        JR.rput(this, :ADMINSERVER, "ADMINSERVER")
        JR.rput(this, :ADMINPORT, "ADMINPORT")
        JR.rput(this, :CUSTOMERJDBCDRIVER, "CUSTOMER_JDBCDRIVER")
        JR.rput(this, :CUSTOMERNAME, "CUSTOMERNAME")
        JR.rput(this, :CUSTOMERUSERNAME, "CUSTOMERUSERNAME")
        JR.rput(this, :CUSTOMERPASSWORD, "CUSTOMERPASSWORD")
        JR.rput(this, :CUSTOMERSCHEMA, "CUSTOMERSCHEMA")
        JR.rput(this, :CUSTOMERSERVER, "CUSTOMERSERVER")
        JR.rput(this, :CUSTOMERPORT, "CUSTOMERPORT")
        JR.rput(this, :HISTORYJDBCDRIVER, "HISTORY_JDBCDRIVER")
        JR.rput(this, :HISTORYNAME, "HISTORYNAME")
        JR.rput(this, :HISTORYUSERNAME, "HISTORYUSERNAME")
        JR.rput(this, :HISTORYPASSWORD, "HISTORYPASSWORD")
        JR.rput(this, :HISTORYSCHEMA, "HISTORYSCHEMA")
        JR.rput(this, :HISTORYSERVER, "HISTORYSERVER")
        JR.rput(this, :HISTORYPORT, "HISTORYPORT")
        JR.rput(this, :LOGJDBCDRIVER, "LOG_JDBCDRIVER")
        JR.rput(this, :LOGNAME, "LOGNAME")
        JR.rput(this, :LOGUSERNAME, "LOGUSERNAME")
        JR.rput(this, :LOGPASSWORD, "LOGPASSWORD")
        JR.rput(this, :LOGSCHEMA, "LOGSCHEMA")
        JR.rput(this, :LOGSERVER, "LOGSERVER")
        JR.rput(this, :LOGPORT, "LOGPORT")
        JR.rput(this, :INVENTORYJDBCDRIVER, "INVENTORY_JDBCDRIVER")
        JR.rput(this, :INVENTORYNAME, "INVENTORYNAME")
        JR.rput(this, :INVENTORYUSERNAME, "INVENTORYUSERNAME")
        JR.rput(this, :INVENTORYPASSWORD, "INVENTORYPASSWORD")
        JR.rput(this, :INVENTORYSCHEMA, "INVENTORYSCHEMA")
        JR.rput(this, :INVENTORYSERVER, "INVENTORYSERVER")
        JR.rput(this, :INVENTORYPORT, "INVENTORYPORT")
        JR.rput(this, :STATICPAGESJDBCDRIVER, "STATICPAGES_JDBCDRIVER")
        JR.rput(this, :STATICPAGESNAME, "STATICPAGESNAME")
        JR.rput(this, :STATICPAGESUSERNAME, "STATICPAGESUSERNAME")
        JR.rput(this, :STATICPAGESPASSWORD, "STATICPAGESPASSWORD")
        JR.rput(this, :STATICPAGESSCHEMA, "STATICPAGESSCHEMA")
        JR.rput(this, :STATICPAGESSERVER, "STATICPAGESSERVER")
        JR.rput(this, :STATICPAGESPORT, "STATICPAGESPORT")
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
    InitializerData.jstatic_instance()
  end


  def jm_getJdbcDriverSolutionInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>"])
        JR.call(l_stringBuffer, :jm_append, ["1. A JDBC driver you specified is not in your classpath.<br/>"])
        JR.call(l_stringBuffer, :jm_append, ["Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>"])
        JR.call(l_stringBuffer, :jm_append, ["Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>"])
        JR.call(l_stringBuffer, :jm_append, ["Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>"])
        JR.call(l_stringBuffer, :jm_append, ["2. The JDBC driver you specified does not exit.<br/>"])
        JR.call(l_stringBuffer, :jm_append, ["Solution: Get a JDBC driver. <br/>"])
        JR.call(l_stringBuffer, :jm_append, ["3. The JDBC driver you specified is not valid.<br/>"])
        JR.call(l_stringBuffer, :jm_append, ["Solution: Use a valid JDBC driver.<p/>"])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


