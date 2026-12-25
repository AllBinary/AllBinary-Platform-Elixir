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

defmodule AbFileUpload do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: FileUpload
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getItemIterator), do: HttpServletRequest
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


  def jnew(p_fileItemFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_fileItemFactory)
    this
  end

  def jinit(this, p_fileItemFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        FileUpload.jinit(this, p_fileItemFactory)
        AbFileUpload.jinitfields(this)
    end)
  end


  def jm_getItemIterator(this, p_request) do
    _ = this
    JR.scall(FileUpload, :jm_getItemIterator, [this, ServletRequestContext.jnew(p_request)])
  end
end


