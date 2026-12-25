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
# package org.allbinary.logic.communication.http.file.upload

defmodule HttpFilePermissions do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :file, nil)
    JR.put(this, :userRoles, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        JR.rput(this, :userRoles, BasicArrayListD.jnew())
    nil
  end


  def jnew(p_fullPath) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_fullPath)
    this
  end

  def jinit(this, p_fullPath) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :file, AbFile.jm_createAbFileFromAbPath(AbPath.jnew(JR.call(p_fullPath, :jm_toFileSystemString, []), JR.get(FileUploadData.jm_getInstance(), :FILE))))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Loading Privileges: " <> JR.str(JR.call(p_fullPath, :jm_toFileSystemString, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        if JR.call(this, :jm_isFile, []) do
            JR.call(JR.get(this, :userRoles), :jm_add, [JR.get(BasicUserRoleFactory.jm_getInstance(), :ADMINISTRATOR)])
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["User Roles: " <> JR.str(JR.get(this, :userRoles)), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_isFile(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_isFile, [])
  end


  def jm_getUserRoles(this) do
    _ = this
    JR.get(this, :userRoles)
  end
end


