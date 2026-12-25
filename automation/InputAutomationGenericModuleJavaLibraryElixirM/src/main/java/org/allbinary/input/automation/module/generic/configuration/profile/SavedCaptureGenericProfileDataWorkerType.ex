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
# package org.allbinary.input.automation.module.generic.configuration.profile

defmodule SavedCaptureGenericProfileDataWorkerType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GenericProfileDataWorkerType
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPath), do: String
  def jparam_type(_), do: nil

def jstatic_SAVED_CAPTURE(), do: JR.static_get(__MODULE__, :SAVED_CAPTURE, fn -> nil end)
  def jstatic_set_SAVED_CAPTURE(value), do: JR.static_put(__MODULE__, :SAVED_CAPTURE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SAVED_CAPTURE, fn -> jstatic_set_SAVED_CAPTURE(SavedCaptureGenericProfileDataWorkerType.jnew("Saved " <> JR.str(JR.call(InputImageType.jstatic_CAPTURE(), :jm_getName, [])), "c:\\share\\captures\\2\\", 100)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :path, nil)
    JR.put(this, :lastFrame, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_name, p_path, p_lastFrame) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_path) or is_nil(p_path)) and is_integer(p_lastFrame) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_path, p_lastFrame)
    this
  end

  def jinit(this, p_name, p_path, p_lastFrame) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_path) or is_nil(p_path)) and is_integer(p_lastFrame) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GenericProfileDataWorkerType.jinit(this, p_name)
        SavedCaptureGenericProfileDataWorkerType.jinitfields(this)
        JR.call(this, :jm_setPath, [p_path])
        JR.call(this, :jm_setLastFrame, [p_lastFrame])
    end)
  end


  def jm_getPath(this) do
    _ = this
    JR.get(this, :path)
  end


  def jm_setPath(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :path, p_path)
    end)
  end

  def jm_setPath(this, a1), do: JR.scall(GenericProfileDataWorkerType, :jm_setPath, [this, a1])


  def jm_getLastFrame(this) do
    _ = this
    JR.get(this, :lastFrame)
  end


  def jm_setLastFrame(this, p_lastFrame) when is_integer(p_lastFrame) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :lastFrame, p_lastFrame)
    end)
  end

  def jm_setLastFrame(this, a1), do: JR.scall(GenericProfileDataWorkerType, :jm_setLastFrame, [this, a1])
end


