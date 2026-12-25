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
# package org.allbinary.input.media.image.capture

defmodule ScreenScavangerRobot do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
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


  def jm_getScreenAsBufferedImages(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "getScreenAsBufferedImages"])
        l_dimScreenSize = JR.call(J.Toolkit.jm_getDefaultToolkit(), :jm_getScreenSize, [])
        l_rectScreenSize = J.Rectangle.jnew(l_dimScreenSize)
        l_robotHashtable = JR.call(InputRobotFactory.jm_getInstance(), :jm_get, [])
        l_bufferedImageArray = JR.anew(1, nil)
        l_index = 0
        l_inputRobotInterface = JR.call(l_robotHashtable, :jm_get, ["Java Robot"])
        JR.aset(l_bufferedImageArray, l_index, JR.call(l_inputRobotInterface, :jm_createScreenCapture, [l_rectScreenSize]))
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Finish", this, "getScreenAsBufferedImages"])
        throw({:jreturn, l_bufferedImageArray})
    end)
  end
end


