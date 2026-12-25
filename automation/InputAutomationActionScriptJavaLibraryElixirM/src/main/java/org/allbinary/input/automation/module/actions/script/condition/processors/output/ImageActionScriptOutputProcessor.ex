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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

defmodule ImageActionScriptOutputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_process, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
        nil
    end)
  end


  def jm_process(p_imageActionScriptOutputInterface, p_frame) do
    JR.method(fn ->
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, ["Start - Processing at: " <> JR.str(JR.call(p_imageActionScriptOutputInterface, :jm_toString, [])), "ImageActionScriptOutputProcessor", JR.get(l_commonStrings, :PROCESS)])
        l_imageTypes = JR.call(p_imageActionScriptOutputInterface, :jm_getImageTypes, [])
        l_vector = JR.call(l_imageTypes, :jm_getVector, [])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n68901 = fn jloop_n68901, l_index ->
          if (l_index < l_size) do
            l_imageType = JR.call(l_vector, :jm_get, [l_index])
            l_imageIOInterface = InputImageIOInterfaceFactory.jm_getInstance(l_imageType)
            JR.call(l_imageIOInterface, :jm_save, [p_frame])
            jloop_n68901.(jloop_n68901, JR.int32(l_index + 1))
          end
        end
        jloop_n68901.(jloop_n68901, 0))
    end)
  end
end


