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
# package org.allbinary.game.displayable.canvas

defmodule NullGameCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryGameCanvas
  def jstatic_method?(:jm_createNull, 0), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_createCanvas, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_draw), do: Graphics
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_NO_GAME(), do: "No Background Game"
  def jstatic_set_NO_GAME(value), do: JR.static_put(__MODULE__, :NO_GAME, value)
def jstatic_TYPE(), do: 1
  def jstatic_set_TYPE(value), do: JR.static_put(__MODULE__, :TYPE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :runningNull, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :runningNull, true)
    nil
  end


  def jm_createNull() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, NullGameCanvas.jnew(AllBinaryGameLayerManager.jm_getNullInstance())})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(LogUtil.jm_getInstance(), :jm_put, [JR.get(CommonStrings.jm_getInstance(), :EXCEPTION), "NullGameCanvas", JR.get(CommonStrings.jm_getInstance(), :GET_INSTANCE), JR.lget(f, :e)])
            throw({:jexception, JR.exception("RuntimeException", "")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (NullGameCanvas.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            NullGameCanvas.jstatic_set_instance(NullGameCanvas.jm_createNull())
        end
        throw({:jreturn, NullGameCanvas.jstatic_instance()})
    end)
  end


  def jm_createCanvas(p_gameLayerManager) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_nullGameCanvas = NullGameCanvas.jnew(p_gameLayerManager)
        JR.call(l_nullGameCanvas, :jm_setInitialized, [true])
        JR.call(l_nullGameCanvas, :jm_setTitle, [NullGameCanvas.jstatic_NO_GAME()])
        throw({:jreturn, l_nullGameCanvas})
    end)
  end


  def jnew(p_gameLayerManager) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameLayerManager)
    this
  end

  def jinit(this, p_gameLayerManager) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryGameCanvas.jinit(this, NullCommandListener.jstatic_NULL_COMMAND_LISTENER(), p_gameLayerManager, NoHighScoresFactory.jm_getInstance(), BasicBuildGameInitializerFactory.jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY(), false)
        NullGameCanvas.jinitfields(this)
        JR.scall(AllBinaryGameCanvas, :jm_setWait, [this, 1200])
    end)
  end


  def jm_isGameOver(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, false})
        end)
    end)
  end


  def jm_setRunning(this, p_running) when is_boolean(p_running) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :runningNull, p_running)
    end)
  end

  def jm_setRunning(this, a1), do: JR.scall(AllBinaryGameCanvas, :jm_setRunning, [this, a1])


  def jm_isRunning(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, JR.get(this, :runningNull)})
        end)
    end)
  end


  def jm_pause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_setPaused, [true])
        end)
    end)
  end


  def jm_unPause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_setPaused, [false])
        end)
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_buildGameInit(this, p_isProgress) when is_boolean(p_isProgress) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_buildGameInit(this, a1), do: JR.scall(AllBinaryGameCanvas, :jm_buildGameInit, [this, a1])


  def jm_draw(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START_RUNNABLE), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END_RUNNABLE), this, JR.get(JR.get(this, :commonStrings), :RUN)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getType(this) do
    _ = this
    NullGameCanvas.jstatic_TYPE()
  end
end


