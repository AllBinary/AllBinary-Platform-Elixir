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

defmodule TestRemoteLogUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_PATH(), do: "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
  def jstatic_set_PATH(value), do: JR.static_put(__MODULE__, :PATH, value)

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
        JR.call(Globals.jm_getInstance(), :jm_init, [JR.call(JR.class_name(this), :jm_getClassLoader, []), TestRemoteLogUtil.jstatic_PATH()])
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), "Test", "TestClass", JR.exception("Exception", "Pretend Exception")])
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      _ = nil
        TestRemoteLogUtil.jnew()
    end)
  end
end


