# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.media.audio

defmodule NullClip do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [Clip]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_open), do: AudioInputStream
  def jparam_type(:jm_isControlSupported), do: Type
  def jparam_type(:jm_getControl), do: Type
  def jparam_type(:jm_addLineListener), do: LineListener
  def jparam_type(:jm_removeLineListener), do: LineListener
  def jparam_type(_), do: nil

def jstatic_NULL_CONTROL(), do: JR.static_get(__MODULE__, :NULL_CONTROL, fn -> NullJ2SEControl.jnew(JR.get(BooleanControl.jstatic_Type(), :MUTE)) end)
  def jstatic_set_NULL_CONTROL(value), do: JR.static_put(__MODULE__, :NULL_CONTROL, value)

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_open(this, p_format, p_data, p_offset, p_bufferSize) when is_integer(p_offset) and is_integer(p_bufferSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :format, p_format)
      JR.lset(f, :data, p_data)
      JR.lset(f, :offset, p_offset)
      JR.lset(f, :bufferSize, p_bufferSize)
        nil
    end)
  end


  def jm_open(this, p_stream) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :stream, p_stream)
        nil
    end)
  end


  def jm_getFrameLength(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end


  def jm_getMicrosecondLength(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end


  def jm_setFramePosition(this, p_frames) when is_integer(p_frames) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :frames, p_frames)
        nil
    end)
  end


  def jm_setMicrosecondPosition(this, p_microseconds) when is_integer(p_microseconds) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :microseconds, p_microseconds)
        nil
    end)
  end


  def jm_setLoopPoints(this, p_start, p_end) when is_integer(p_start) and is_integer(p_end) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :start, p_start)
      JR.lset(f, :end, p_end)
        nil
    end)
  end


  def jm_loop(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :count, p_count)
        nil
    end)
  end


  def jm_drain(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_flush(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_isRunning(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end


  def jm_isActive(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end


  def jm_getFormat(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, NullAudioFormat.jstatic_NULL_AUDIO_FORMAT()})
    end)
  end


  def jm_getBufferSize(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end


  def jm_available(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end


  def jm_getFramePosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end


  def jm_getLongFramePosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end


  def jm_getMicrosecondPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end


  def jm_getLevel(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0.0})
    end)
  end


  def jm_getLineInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, Info.jnew(JR.class_name(this), NullAudioFormat.jstatic_NULL_AUDIO_FORMAT())})
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_isOpen(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end


  def jm_getControls(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.anew(0, nil)})
    end)
  end


  def jm_isControlSupported(this, p_control) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :control, p_control)
        throw({:jreturn, false})
    end)
  end


  def jm_getControl(this, p_control) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :control, p_control)
        throw({:jreturn, NullClip.jstatic_NULL_CONTROL()})
    end)
  end


  def jm_addLineListener(this, p_listener) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :listener, p_listener)
        nil
    end)
  end


  def jm_removeLineListener(this, p_listener) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :listener, p_listener)
        nil
    end)
  end
end


