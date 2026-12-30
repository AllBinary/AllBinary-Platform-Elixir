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
# package org.allbinary.graphics.displayable

defmodule MyCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MidpCanvas
  def jinterfaces(), do: [DisplayableInterface, MyCommandInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isCommand), do: Command
  def jparam_type(:jm_addCommand), do: Command
  def jparam_type(:jm_removeCommand), do: Command
  def jparam_type(:jm_setCommandListener), do: CommandListener
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_draw), do: Graphics
  def jparam_type(:jm_hasChild), do: MyCanvas
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :canvasStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :displayInfo, nil)
    JR.put(this, :name, nil)
    JR.put(this, :childNameList, nil)
    JR.put(this, :commandStack, nil)
    JR.put(this, :commandListener, nil)
    JR.put(this, :paused, false)
    JR.put(this, :touchME, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :canvasStrings, CanvasStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        
        
        
        JR.rput(this, :commandListener, NullCommandListener.jstatic_NULL_COMMAND_LISTENER())
        
        JR.rput(this, :touchME, TouchJ2ME.jnew())
    nil
  end


  def jnew(p_name, p_childNameList) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_childNameList)
    this
  end

  def jinit(this, p_name, p_childNameList) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      MidpCanvas.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.call(JR.get(this, :displayInfo), :jm_update, [this, JR.get(JR.get(this, :canvasStrings), :CONSTRUCTOR)])
        JR.rput(this, :name, p_name)
        JR.rput(this, :childNameList, p_childNameList)
        JR.rput(this, :commandStack, JR.call(StdUtil.jm_getInstance(), :jm_createStack, []))
    end)
  end


  def jm_getWidth(this) do
    _ = this
    JR.scall(MidpCanvas, :jm_getWidth, [this])
  end


  def jm_getHeight(this) do
    _ = this
    JR.scall(MidpCanvas, :jm_getHeight, [this])
  end


  def jm_setFullScreenMode(this, p_mode) when is_boolean(p_mode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(MidpCanvas, :jm_setFullScreenMode, [this, p_mode])
        JR.call(JR.get(this, :displayInfo), :jm_update, [this, JR.get(JR.get(this, :canvasStrings), :SET_FULL_SCREEN_MODE)])
    end)
  end

  def jm_setFullScreenMode(this, a1), do: JR.scall(MidpCanvas, :jm_setFullScreenMode, [this, a1])


  def jm_sizeChanged(this, p_w, p_h) when is_integer(p_w) and is_integer(p_h) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :displayInfo), :jm_update, [this, JR.get(JR.get(this, :canvasStrings), :SIZE_CHANGED)])
    end)
  end

  def jm_sizeChanged(this, a1, a2), do: JR.scall(MidpCanvas, :jm_sizeChanged, [this, a1, a2])


  def jm_getCommandStack(this) do
    _ = this
    JR.get(this, :commandStack)
  end


  def jm_isCommand(this, p_command) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, JR.call(JR.get(this, :commandStack), :jm_contains, [p_command])})
        end)
    end)
  end


  def jm_addCommand(this, p_command) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if !JR.call(JR.get(this, :commandStack), :jm_contains, [p_command]) do
                JR.call(JR.get(this, :commandStack), :jm_push, [p_command])
                JR.scall(MidpCanvas, :jm_addCommand, [this, p_command])
            end
        end)
    end)
  end


  def jm_removeCommand(this, p_command) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :commandStack), :jm_removeElement, [p_command])
            JR.scall(MidpCanvas, :jm_removeCommand, [this, p_command])
        end)
    end)
  end


  def jm_removeAllCommands(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_size = JR.call(JR.get(this, :commandStack), :jm_size, [])
            (jloop_n81208 = fn jloop_n81208, l_index ->
              if (l_index < l_size) do
                JR.scall(MidpCanvas, :jm_removeCommand, [this, JR.call(JR.get(this, :commandStack), :jm_pop, [])])
                jloop_n81208.(jloop_n81208, JR.int32(l_index + 1))
              end
            end
            jloop_n81208.(jloop_n81208, 0))
        end)
    end)
  end


  def jm_setCommandListener(this, p_l) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(MidpCanvas, :jm_setCommandListener, [this, p_l])
        JR.rput(this, :commandListener, p_l)
    end)
  end


  def jm_getCustomCommandListener(this) do
    _ = this
    JR.get(this, :commandListener)
  end


  def jm_isPaused(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, JR.get(this, :paused)})
        end)
    end)
  end


  def jm_removePauseCommand(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_removeCommand, [JR.get(MyCommandsFactory.jm_getInstance(), :PAUSE_COMMAND)])
    end)
  end


  def jm_pause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :canvasStrings), :PAUSE)])
            JR.call(this, :jm_removePauseCommand, [])
            JR.call(this, :jm_addCommand, [JR.get(MyCommandsFactory.jm_getInstance(), :RESUME_COMMAND)])
            JR.call(this, :jm_setPaused, [true])
        end)
    end)
  end


  def jm_unPause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :canvasStrings), :UN_PAUSE)])
            JR.call(this, :jm_removeCommand, [JR.get(MyCommandsFactory.jm_getInstance(), :RESUME_COMMAND)])
            JR.call(this, :jm_addCommand, [JR.get(MyCommandsFactory.jm_getInstance(), :PAUSE_COMMAND)])
            JR.call(this, :jm_setPaused, [false])
        end)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :displayInfo), :jm_process, [])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_draw(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_hasChild(this, p_displayable) do
    _ = this
    JR.call(JR.get(this, :childNameList), :jm_contains, [JR.get(p_displayable, :name)])
  end


  def jm_destroy(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Destroyed MyCanvas", this, "destroy"])
    end)
  end


  def jm_setPaused(this, p_isPaused) when is_boolean(p_isPaused) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :paused, p_isPaused)
    end)
  end

  def jm_setPaused(this, a1), do: JR.scall(MidpCanvas, :jm_setPaused, [this, a1])


  def jm_keyPressedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_keyPressedByDevice(this, a1, a2), do: JR.scall(MidpCanvas, :jm_keyPressedByDevice, [this, a1, a2])


  def jm_keyRepeatedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_keyRepeatedByDevice(this, a1, a2), do: JR.scall(MidpCanvas, :jm_keyRepeatedByDevice, [this, a1, a2])


  def jm_keyReleasedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_keyReleasedByDevice(this, a1, a2), do: JR.scall(MidpCanvas, :jm_keyReleasedByDevice, [this, a1, a2])


  def jm_pointerDragged(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :touchME), :jm_pointerDragged, [p_x, p_y])
    end)
  end

  def jm_pointerDragged(this, a1, a2), do: JR.scall(MidpCanvas, :jm_pointerDragged, [this, a1, a2])


  def jm_pointerPressed(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :touchME), :jm_pointerPressed, [p_x, p_y])
    end)
  end

  def jm_pointerPressed(this, a1, a2), do: JR.scall(MidpCanvas, :jm_pointerPressed, [this, a1, a2])


  def jm_pointerReleased(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :touchME), :jm_pointerReleased, [p_x, p_y])
    end)
  end

  def jm_pointerReleased(this, a1, a2), do: JR.scall(MidpCanvas, :jm_pointerReleased, [this, a1, a2])


  def jm_nextSong(this, p_nextSongSound, p_leftVolume, p_rightVolume) when is_integer(p_leftVolume) and is_integer(p_rightVolume) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_nextSong(this, a1, a2, a3), do: JR.scall(MidpCanvas, :jm_nextSong, [this, a1, a2, a3])
end


