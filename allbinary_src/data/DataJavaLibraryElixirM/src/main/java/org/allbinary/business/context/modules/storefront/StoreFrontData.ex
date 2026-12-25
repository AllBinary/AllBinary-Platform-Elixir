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

defmodule StoreFrontData do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(StoreFrontData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :CANCEL, nil)
    JR.put(this, :SELECT, nil)
    JR.put(this, :INSTALL, nil)
    JR.put(this, :INSTALL_COMPLETE, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :CURRENTHOSTNAME, nil)
    JR.put(this, :CURRENTHOSTNAMEPATH, nil)
    JR.put(this, :CURRENTHOMEHOSTNAME, nil)
    JR.put(this, :CURRENTHOMEHOSTNAMEPATH, nil)
    JR.put(this, :HOMEHOSTNAME, nil)
    JR.put(this, :HOMEHOSTNAMEPATH, nil)
    JR.put(this, :HOSTNAME, nil)
    JR.put(this, :HOSTNAMEPATH, nil)
    JR.put(this, :TESTHOMEHOSTNAME, nil)
    JR.put(this, :TESTHOMEHOSTNAMEPATH, nil)
    JR.put(this, :TESTHOSTNAME, nil)
    JR.put(this, :TESTHOSTNAMEPATH, nil)
    JR.put(this, :IMAGEPATH, nil)
    JR.put(this, :STATICPATH, nil)
    JR.put(this, :CATEGORYPATH, nil)
    JR.put(this, :INVENTORYCONTROL, nil)
    JR.put(this, :CONFIGURATION, nil)
    JR.put(this, :SUBSTORES, nil)
    JR.put(this, :TAGLOCATION, nil)
    JR.put(this, :PACKAGELOCATION, nil)
    JR.put(this, :FTP, nil)
    JR.put(this, :FTPPATH, nil)
    JR.put(this, :FTPUSERNAME, nil)
    JR.put(this, :FTPPASSWORD, nil)
    JR.put(this, :TESTFTP, nil)
    JR.put(this, :TESTFTPPATH, nil)
    JR.put(this, :TESTFTPUSERNAME, nil)
    JR.put(this, :TESTFTPPASSWORD, nil)
    JR.put(this, :SELECTSTORENAME, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :CANCEL, "Cancel Store Front")
        JR.rput(this, :SELECT, "Select Store Front")
        JR.rput(this, :INSTALL, "Install Store Front")
        JR.rput(this, :INSTALL_COMPLETE, "Install Store Front Complete")
        JR.rput(this, :NAME, "STOREFRONT_NAME")
        JR.rput(this, :CURRENTHOSTNAME, "STOREFRONT_CURRENTHOSTNAME")
        JR.rput(this, :CURRENTHOSTNAMEPATH, "STOREFRONT_CURRENTHOSTNAMEPATH")
        JR.rput(this, :CURRENTHOMEHOSTNAME, "STOREFRONT_CURRENTHOMEHOSTNAME")
        JR.rput(this, :CURRENTHOMEHOSTNAMEPATH, "STOREFRONT_CURRENTHOMEHOSTNAMEPATH")
        JR.rput(this, :HOMEHOSTNAME, "STOREFRONT_HOMEHOSTNAME")
        JR.rput(this, :HOMEHOSTNAMEPATH, "STOREFRONT_HOMEHOSTNAMEPATH")
        JR.rput(this, :HOSTNAME, "STOREFRONT_HOSTNAME")
        JR.rput(this, :HOSTNAMEPATH, "STOREFRONT_HOSTNAMEPATH")
        JR.rput(this, :TESTHOMEHOSTNAME, "STOREFRONT_TESTHOMEHOSTNAME")
        JR.rput(this, :TESTHOMEHOSTNAMEPATH, "STOREFRONT_TESTHOMEHOSTNAMEPATH")
        JR.rput(this, :TESTHOSTNAME, "STOREFRONT_TESTHOSTNAME")
        JR.rput(this, :TESTHOSTNAMEPATH, "STOREFRONT_TESTHOSTNAMEPATH")
        JR.rput(this, :IMAGEPATH, "STOREFRONT_IMAGEPATH")
        JR.rput(this, :STATICPATH, "STOREFRONT_STATICPATH")
        JR.rput(this, :CATEGORYPATH, "STOREFRONT_CATEGORYPATH")
        JR.rput(this, :INVENTORYCONTROL, "STOREFRONT_INVENTORYCONTROL")
        JR.rput(this, :CONFIGURATION, "STOREFRONT_CONFIGURATION")
        JR.rput(this, :SUBSTORES, "STOREFRONT_SUBSTORES")
        JR.rput(this, :TAGLOCATION, "STOREFRONT_TAGLOCATION")
        JR.rput(this, :PACKAGELOCATION, "STOREFRONT_PACKAGELOCATION")
        JR.rput(this, :FTP, "STOREFRONT_FTP")
        JR.rput(this, :FTPPATH, "STOREFRONT_FTPPATH")
        JR.rput(this, :FTPUSERNAME, "STOREFRONT_FTPUSERNAME")
        JR.rput(this, :FTPPASSWORD, "STOREFRONT_FTPPASSWORD")
        JR.rput(this, :TESTFTP, "STOREFRONT_TESTFTP")
        JR.rput(this, :TESTFTPPATH, "STOREFRONT_TESTFTPPATH")
        JR.rput(this, :TESTFTPUSERNAME, "STOREFRONT_TESTFTPUSERNAME")
        JR.rput(this, :TESTFTPPASSWORD, "STOREFRONT_TESTFTPPASSWORD")
        JR.rput(this, :SELECTSTORENAME, "STOREFRONT_SELECTSTORENAME")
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
    StoreFrontData.jstatic_instance()
  end
end


