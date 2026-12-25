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
# package org.allbinary.business.context.modules.storefront

defmodule StoreFrontInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TableMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setContextConfigurationInterface), do: ContextConfigurationInterface
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setBasketName), do: String
  def jparam_type(:jm_setHomeHostName), do: String
  def jparam_type(:jm_setHomeHostNamePath), do: String
  def jparam_type(:jm_setHostName), do: String
  def jparam_type(:jm_setHostNamePath), do: String
  def jparam_type(:jm_setTestHomeHostName), do: String
  def jparam_type(:jm_setTestHomeHostNamePath), do: String
  def jparam_type(:jm_setTestHostName), do: String
  def jparam_type(:jm_setTestHostNamePath), do: String
  def jparam_type(:jm_setImagePath), do: String
  def jparam_type(:jm_setStaticPath), do: String
  def jparam_type(:jm_setCategoryPath), do: String
  def jparam_type(:jm_setPackageLocation), do: String
  def jparam_type(:jm_setInventoryControl), do: String
  def jparam_type(:jm_setFtp), do: String
  def jparam_type(:jm_setFtpPath), do: String
  def jparam_type(:jm_setFtpUserName), do: String
  def jparam_type(:jm_setFtpPassword), do: String
  def jparam_type(:jm_setTestFtp), do: String
  def jparam_type(:jm_setTestFtpPath), do: String
  def jparam_type(:jm_setTestFtpUserName), do: String
  def jparam_type(:jm_setTestFtpPassword), do: String
  def jparam_type(:jm_setTimeCreated), do: String
  def jparam_type(:jm_setLastModified), do: String
  def jparam_type(_), do: nil



  def jm_isNameValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isNameValid")})
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isValid")})
    end)
  end


  def jm_nameValidationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "nameValidationInfo")})
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "validationInfo")})
    end)
  end


  def jm_getTestHtmlPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTestHtmlPath")})
    end)
  end


  def jm_getCurrentHostName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCurrentHostName")})
    end)
  end


  def jm_getCurrentHostNamePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCurrentHostNamePath")})
    end)
  end


  def jm_getCurrentHomeHostName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCurrentHomeHostName")})
    end)
  end


  def jm_getCurrentHomeHostNamePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCurrentHomeHostNamePath")})
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getName")})
    end)
  end


  def jm_getBasketName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getBasketName")})
    end)
  end


  def jm_getHomeHostName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getHomeHostName")})
    end)
  end


  def jm_getHomeHostNamePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getHomeHostNamePath")})
    end)
  end


  def jm_getHostName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getHostName")})
    end)
  end


  def jm_getHostNamePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getHostNamePath")})
    end)
  end


  def jm_getTestHomeHostName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTestHomeHostName")})
    end)
  end


  def jm_getTestHomeHostNamePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTestHomeHostNamePath")})
    end)
  end


  def jm_getTestHostName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTestHostName")})
    end)
  end


  def jm_getTestHostNamePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTestHostNamePath")})
    end)
  end


  def jm_getStaticPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getStaticPath")})
    end)
  end


  def jm_getCategoryPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCategoryPath")})
    end)
  end


  def jm_getSubStores(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getSubStores")})
    end)
  end


  def jm_getTagLocation(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTagLocation")})
    end)
  end


  def jm_getPackageLocation(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getPackageLocation")})
    end)
  end


  def jm_getInventoryControl(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInventoryControl")})
    end)
  end


  def jm_getContextConfigurationInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getContextConfigurationInterface")})
    end)
  end


  def jm_setContextConfigurationInterface(this, p_contextConfigurationInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setContextConfigurationInterface")})
    end)
  end


  def jm_getFtp(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getFtp")})
    end)
  end


  def jm_getFtpPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getFtpPath")})
    end)
  end


  def jm_getFtpUserName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getFtpUserName")})
    end)
  end


  def jm_getFtpPassword(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getFtpPassword")})
    end)
  end


  def jm_getTestFtp(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTestFtp")})
    end)
  end


  def jm_getTestFtpPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTestFtpPath")})
    end)
  end


  def jm_getTestFtpUserName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTestFtpUserName")})
    end)
  end


  def jm_getTestFtpPassword(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTestFtpPassword")})
    end)
  end


  def jm_getTimeCreated(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTimeCreated")})
    end)
  end


  def jm_getLastModified(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getLastModified")})
    end)
  end


  def jm_setName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setName")})
    end)
  end


  def jm_setBasketName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setBasketName")})
    end)
  end


  def jm_setHomeHostName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setHomeHostName")})
    end)
  end


  def jm_setHomeHostNamePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setHomeHostNamePath")})
    end)
  end


  def jm_setHostName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setHostName")})
    end)
  end


  def jm_setHostNamePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setHostNamePath")})
    end)
  end


  def jm_setTestHomeHostName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTestHomeHostName")})
    end)
  end


  def jm_setTestHomeHostNamePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTestHomeHostNamePath")})
    end)
  end


  def jm_setTestHostName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTestHostName")})
    end)
  end


  def jm_setTestHostNamePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTestHostNamePath")})
    end)
  end


  def jm_setImagePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setImagePath")})
    end)
  end


  def jm_setStaticPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setStaticPath")})
    end)
  end


  def jm_setCategoryPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setCategoryPath")})
    end)
  end


  def jm_setPackageLocation(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setPackageLocation")})
    end)
  end


  def jm_setInventoryControl(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setInventoryControl")})
    end)
  end


  def jm_setFtp(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setFtp")})
    end)
  end


  def jm_setFtpPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setFtpPath")})
    end)
  end


  def jm_setFtpUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setFtpUserName")})
    end)
  end


  def jm_setFtpPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setFtpPassword")})
    end)
  end


  def jm_setTestFtp(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTestFtp")})
    end)
  end


  def jm_setTestFtpPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTestFtpPath")})
    end)
  end


  def jm_setTestFtpUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTestFtpUserName")})
    end)
  end


  def jm_setTestFtpPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTestFtpPassword")})
    end)
  end


  def jm_setTimeCreated(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTimeCreated")})
    end)
  end


  def jm_setLastModified(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setLastModified")})
    end)
  end


  def jm_install(this, p_current, p_total) when is_integer(p_current) and is_integer(p_total) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "install")})
    end)
  end
end


