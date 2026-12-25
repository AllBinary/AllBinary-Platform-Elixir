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
# package org.allbinary.game.score.displayable

defmodule HighScoresCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameCommandCanvas
  def jinterfaces(), do: [HighScoresResultsListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_updateCommand), do: Command
  def jparam_type(:jm_setPaintable), do: Paintable
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "HighScoresCanvas"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :paintable, nil)
    JR.put(this, :highScoreCommandsFactory, nil)
    JR.put(this, :waitPaintable, nil)
    JR.put(this, :highScoresPaintable, nil)
    JR.put(this, :highScoresFactoryInterface, nil)
    JR.put(this, :colorFillPaintable, nil)
    JR.put(this, :highScoresHelper, nil)
    JR.put(this, :gameInfo, nil)
    JR.put(this, :highScoresCanvasInputProcessor, nil)
    JR.put(this, :currentCommand, nil)
    JR.put(this, :hasPainted, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :paintable, NullPaintable.jm_getInstance())
        JR.rput(this, :highScoreCommandsFactory, HighScoreCommandsFactory.jm_getInstance())
        JR.rput(this, :waitPaintable, SimpleTextPaintable.jnew(JR.get(JR.get(this, :commonStrings), :PLEASE_WAIT_FOR_SERVER), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        
        
        
        JR.rput(this, :highScoresHelper, HighScoresHelperBase.jnew())
        
        
        JR.rput(this, :currentCommand, JR.aget(JR.get(JR.get(this, :highScoreCommandsFactory), :HIGH_SCORE_COMMANDS), 0))
        JR.put(this, :hasPainted, false)
    nil
  end


  def jnew(p_commandListener, p_allBinaryGameLayerManager, p_gameInfo, p_paintable, p_highScoresFactoryInterface, p_highScoresCanvasInputProcessorFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_commandListener, p_allBinaryGameLayerManager, p_gameInfo, p_paintable, p_highScoresFactoryInterface, p_highScoresCanvasInputProcessorFactoryInterface)
    this
  end

  def jinit(this, p_commandListener, p_allBinaryGameLayerManager, p_gameInfo, p_paintable, p_highScoresFactoryInterface, p_highScoresCanvasInputProcessorFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GameCommandCanvas.jinit(this, p_commandListener, HighScoresCanvas.jstatic_NAME(), JR.call(p_allBinaryGameLayerManager, :jm_getBackgroundBasicColor, []), JR.call(p_allBinaryGameLayerManager, :jm_getForegroundBasicColor, []))
        HighScoresCanvas.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(this, :highScoresPaintable, p_paintable)
        JR.rput(this, :highScoresFactoryInterface, p_highScoresFactoryInterface)
        JR.rput(this, :highScoresCanvasInputProcessor, JR.call(p_highScoresCanvasInputProcessorFactoryInterface, :jm_getInstance, [this]))
        JR.rput(this, :gameInfo, p_gameInfo)
        JR.call(JR.get(this, :waitPaintable), :jm_setBasicColorP, [JR.call(p_allBinaryGameLayerManager, :jm_getForegroundBasicColor, [])])
        JR.call(__MODULE__.jm_getHighScoresPaintable(this), :jm_setBasicColorP, [JR.call(p_allBinaryGameLayerManager, :jm_getForegroundBasicColor, [])])
        JR.rput(this, :colorFillPaintable, JR.call(ColorFillPaintableFactory.jm_getInstance(), :jm_getInstance, [JR.call(p_allBinaryGameLayerManager, :jm_getBackgroundBasicColor, []), false]))
        if (JR.alength(JR.call(JR.get(this, :highScoresHelper), :jm_getHighScoresArray, [])) == JR.alength(JR.get(NoHighScoresFactory.jm_getInstance(), :NO_HIGH_SCORES))) do
            __MODULE__.jm_setPaintable(this, JR.get(this, :waitPaintable))
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Show HighScores that are already loaded", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            JR.call(this, :jm_updateCommand, [JR.get(this, :currentCommand)])
            __MODULE__.jm_setPaintable(this, __MODULE__.jm_getHighScoresPaintable(this))
        end
        JR.call(SecondaryThreadPool.jm_getInstance(), :jm_runTask, [HighScoreRunnable.jnew(this)])
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_addCommand, [JR.get(GameCommandsFactory.jm_getInstance(), :CLOSE_AND_SHOW_GAME_CANVAS)])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(GameCommandCanvas, :jm_open, [this])
        JR.call(JR.get(this, :highScoresCanvasInputProcessor), :jm_open, [])
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(GameCommandCanvas, :jm_close, [this])
        JR.call(JR.get(this, :highScoresCanvasInputProcessor), :jm_close, [])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :colorFillPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :paintable), :jm_paint, [p_graphics])
        if (JR.get(this, :waitPaintable) != JR.get(this, :paintable)) do
            JR.call(JR.get(this, :highScoresCanvasInputProcessor), :jm_paint, [p_graphics])
        end
        JR.scall(GameCommandCanvas, :jm_paint, [this, p_graphics])
        JR.put(this, :hasPainted, true)
    end)
  end


  def jm_executeUpdate(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :highScoresFactoryInterface), :jm_fetchHighScores, [JR.call(this, :jm_getGameInfo, []), this])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :UPDATE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getHighScoresPaintable(this) do
    _ = this
    JR.get(this, :highScoresPaintable)
  end


  def jm_setHighScoresArray(this, p_highScoresArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (p_highScoresArray != nil) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :START)]), :jm_appendint, [JR.alength(p_highScoresArray)]), :jm_toString, []), this, "setHighScoresArray"])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "setHighScoresArray"])
            end
            JR.call(JR.get(this, :highScoresHelper), :jm_setHighScoresArray, [p_highScoresArray])
            JR.call(this, :jm_updateCommand, [JR.get(this, :currentCommand)])
            __MODULE__.jm_setPaintable(this, __MODULE__.jm_getHighScoresPaintable(this))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :UPDATE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_updateCommand(this, p_command) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :START)]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_command])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
        l_gameCommandsFactory = GameCommandsFactory.jm_getInstance()
        if JR.call(JR.get(this, :highScoreCommandsFactory), :jm_isHighScoreCommand, [p_command]) do
            l_index = JR.call(JR.get(this, :highScoreCommandsFactory), :jm_getIndex, [p_command])
            JR.lset(f, :nextIndex, JR.int32(l_index + 1))
            l_highScoresArray = JR.call(JR.get(this, :highScoresHelper), :jm_getHighScoresArray, [])
            if (JR.lget(f, :nextIndex) >= JR.alength(l_highScoresArray)) do
                JR.lset(f, :nextIndex, 0)
            end
            if (JR.alength(l_highScoresArray) > 0) do
                JR.call(__MODULE__.jm_getHighScoresPaintable(this), :jm_setHighScores, [JR.aget(l_highScoresArray, l_index)])
            else
                JR.call(__MODULE__.jm_getHighScoresPaintable(this), :jm_setHighScores, [NullHighScoresSingletonFactory.jm_getInstance()])
            end
            if (l_index != JR.lget(f, :nextIndex)) do
                JR.call(this, :jm_removeAllCommands, [])
                JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :CLOSE_AND_SHOW_GAME_CANVAS)])
                JR.call(this, :jm_addCommand, [JR.aget(JR.get(JR.get(this, :highScoreCommandsFactory), :HIGH_SCORE_COMMANDS), JR.lget(f, :nextIndex))])
            end
        end
        JR.rput(this, :currentCommand, p_command)
        JR.call(this, :jm_close, [])
        JR.scall(GameCommandCanvas, :jm_initMenu, [this])
        JR.call(this, :jm_open, [])
        JR.call(JR.get(this, :repaintBehavior), :jm_onChangeRepaint, [this])
    end)
  end


  def jm_getGameInfo(this) do
    _ = this
    JR.get(this, :gameInfo)
  end


  def jm_setPaintable(this, p_paintable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :paintable, p_paintable)
        JR.call(JR.get(this, :repaintBehavior), :jm_onChangeRepaint, [this])
    end)
  end
end


