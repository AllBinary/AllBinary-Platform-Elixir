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
# package org.allbinary.logic.communication.log

defmodule LogData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :MAX, 0)
    JR.put(this, :extension, nil)
    JR.put(this, :backupFileExt, nil)
    JR.put(this, :ALLBINARY, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :DESCRIPTION, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :MAX, 5000000)
        JR.rput(this, :extension, "log")
        JR.rput(this, :backupFileExt, JR.str(JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)) <> "bak" <> JR.str(JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)) <> "txt")
        JR.rput(this, :ALLBINARY, "allbinary")
        JR.rput(this, :NAME, "LOG_NAME")
        JR.rput(this, :DESCRIPTION, "LOG_DESCRIPTION")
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
end


