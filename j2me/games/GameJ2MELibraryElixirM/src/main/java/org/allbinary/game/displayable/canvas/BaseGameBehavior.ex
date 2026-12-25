# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

defmodule BaseGameBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DemoGameBehavior
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_pause), do: AllBinaryGameCanvas
  def jparam_type(:jm_unPause), do: AllBinaryGameCanvas
  def jparam_type(:jm_updateTouch), do: AllBinaryGameCanvas
  def jparam_type(:jm_updateScreenButtonPaintable), do: AllBinaryGameCanvas
  def jparam_type(:jm_setGameState), do: AllBinaryGameCanvas
  def jparam_type(:jm_removeAllGameKeyInputListeners), do: AllBinaryGameCanvas
  def jparam_type(:jm_updateEndGameProcessor), do: AllBinaryGameCanvas
  def jparam_type(:jm_buildGame), do: AllBinaryGameCanvas
  def jparam_type(:jm_run), do: AllBinaryGameCanvas
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> nil end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceC, fn -> jstatic_set_instanceC(BaseGameBehavior.jnew()) end)
    end)
    nil
  end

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
    DemoGameBehavior.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    BaseGameBehavior.jstatic_instanceC()
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameAdState = JR.call(GameAdStateFactory.jm_getInstance(), :jm_getCurrentInstance, [])
        JR.call(l_gameAdState, :jm_playingAdState, [])
    end)
  end


  def jm_pause(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        if JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL_AS_GAME_THREAD)]) do
            l_currentDisplayableFactory = CurrentDisplayableFactory.jm_getInstance()
            JR.call(l_currentDisplayableFactory, :jm_setRunnable, [JR.get(p_allBinaryGameCanvas, :gamePauseRunnable)])
        end
    end)
  end


  def jm_unPause(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(Features.jm_getInstance(), :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL_AS_GAME_THREAD)]) do
            l_currentDisplayableFactory = CurrentDisplayableFactory.jm_getInstance()
            JR.call(l_currentDisplayableFactory, :jm_setRunnable, [JR.get(p_allBinaryGameCanvas, :gameRunnable)])
            JR.call(l_currentDisplayableFactory, :jm_setDisplayable, [p_allBinaryGameCanvas])
        end
    end)
  end


  def jm_updateTouch(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_updateTouch2, [])
    end)
  end


  def jm_updateScreenButtonPaintable(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_updateScreenButtonPaintable2, [])
    end)
  end


  def jm_setGameState(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_updateGameState, [])
    end)
  end


  def jm_removeAllGameKeyInputListeners(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_removeAllGameKeyInputListeners2, [])
    end)
  end


  def jm_updateEndGameProcessor(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_updateEndGameProcessor2, [])
    end)
  end


  def jm_buildGame(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_buildGame2, [])
    end)
  end


  def jm_run(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_run2, [])
    end)
  end


  def jm_setHighScore(this, p_abeClientInformation, p_allBinaryGameCanvas, p_name, p_score, p_autoSubmit, p_isLast) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_score) and is_boolean(p_autoSubmit) and is_boolean(p_isLast) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_setHighScore2, [p_abeClientInformation, p_name, p_score, p_autoSubmit, p_isLast])
    end)
  end

  def jm_setHighScore(this, a1, a2, a3, a4, a5, a6), do: JR.scall(DemoGameBehavior, :jm_setHighScore, [this, a1, a2, a3, a4, a5, a6])
end


