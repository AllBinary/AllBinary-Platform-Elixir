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
# package org.allbinary.input.automation.log

defmodule FrameLog do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addInfo), do: String
  def jparam_type(:jm_addActions), do: BasicArrayList
  def jparam_type(:jm_addAction), do: String
  def jparam_type(_), do: nil

def jstatic_frameBytes(), do: JR.static_get(__MODULE__, :frameBytes, fn -> nil end)
  def jstatic_set_frameBytes(value), do: JR.static_put(__MODULE__, :frameBytes, value)
def jstatic_info(), do: JR.static_get(__MODULE__, :info, fn -> nil end)
  def jstatic_set_info(value), do: JR.static_put(__MODULE__, :info, value)
def jstatic_actions(), do: JR.static_get(__MODULE__, :actions, fn -> nil end)
  def jstatic_set_actions(value), do: JR.static_put(__MODULE__, :actions, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :frameBytes, fn -> jstatic_set_frameBytes(JR.call(JR.new_string("Frame: "), :jm_getBytes, [])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :info, fn -> jstatic_set_info(JR.call(JR.new_string("Info: \n"), :jm_getBytes, [])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :actions, fn -> jstatic_set_actions(JR.call(JR.new_string("Actions: \n"), :jm_getBytes, [])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :frame, nil)
    JR.put(this, :infoStringBuffer, nil)
    JR.put(this, :actionsStringBuffer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :infoStringBuffer, StringMaker.jnew())
        JR.rput(this, :actionsStringBuffer, StringMaker.jnew())
    nil
  end


  def jnew(p_frame) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_frame)
    this
  end

  def jinit(this, p_frame) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :frame, p_frame)
    end)
  end


  def jm_addInfo(this, p_infoString) when (is_binary(p_infoString) or is_nil(p_infoString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :infoStringBuffer), :jm_append, [p_infoString])
    end)
  end


  def jm_addActions(this, p_vectorOfStrings) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(p_vectorOfStrings, :jm_size, [])
        (jloop_n68010 = fn jloop_n68010, l_index ->
          if (l_index < l_size) do
            JR.call(this, :jm_addAction, [JR.call(p_vectorOfStrings, :jm_get, [l_index])])
            jloop_n68010.(jloop_n68010, JR.int32(l_index + 1))
          end
        end
        jloop_n68010.(jloop_n68010, 0))
    end)
  end


  def jm_addAction(this, p_action) when (is_binary(p_action) or is_nil(p_action)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :actionsStringBuffer), :jm_append, [p_action])
        JR.call(JR.get(this, :actionsStringBuffer), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
    end)
  end


  def jm_write(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_filePathStringBuffer = StringMaker.jnew()
        JR.call(l_filePathStringBuffer, :jm_append, [ImageOutputData.jstatic_SAVE_PATH()])
        JR.call(l_filePathStringBuffer, :jm_append, [LongUtil.jm_fillIn(JR.call(JR.get(this, :frame), :jm_toString, []))])
        JR.call(l_filePathStringBuffer, :jm_append, [".txt"])
        l_filePath = JR.call(l_filePathStringBuffer, :jm_toString, [])
        l_fileOutputStream = FileOutputStream.jnew(J.File.jnew(l_filePath))
        JR.call(l_fileOutputStream, :jm_write, [FrameLog.jstatic_frameBytes()])
        JR.call(l_fileOutputStream, :jm_write, [JR.call(JR.call(JR.implicit(this, __MODULE__, :jm_getFrame, []), :jm_toString, []), :jm_getBytes, [])])
        JR.call(l_fileOutputStream, :jm_write, [?\n])
        JR.call(l_fileOutputStream, :jm_write, [FrameLog.jstatic_info()])
        JR.call(l_fileOutputStream, :jm_write, [JR.call(JR.call(JR.get(this, :infoStringBuffer), :jm_toString, []), :jm_getBytes, [])])
        JR.call(l_fileOutputStream, :jm_write, [?\n])
        JR.call(l_fileOutputStream, :jm_write, [FrameLog.jstatic_actions()])
        JR.call(l_fileOutputStream, :jm_write, [JR.call(JR.call(JR.get(this, :actionsStringBuffer), :jm_toString, []), :jm_getBytes, [])])
        JR.call(l_fileOutputStream, :jm_close, [])
    end)
  end


  def jm_getFrame(this) do
    _ = this
    JR.get(this, :frame)
  end
end


