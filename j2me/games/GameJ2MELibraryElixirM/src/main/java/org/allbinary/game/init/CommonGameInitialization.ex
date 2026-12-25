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
# package org.allbinary.game.init

defmodule CommonGameInitialization do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseGameInitialization
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
    nil
  end


  def jnew(p_resourceInitializationArray, p_portion) when is_integer(p_portion) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resourceInitializationArray, p_portion)
    this
  end

  def jinit(this, p_resourceInitializationArray, p_portion) when is_integer(p_portion) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseGameInitialization.jinit(this, p_resourceInitializationArray, p_portion)
        CommonGameInitialization.jinitfields(this)
    end)
  end


  def jm_init(this, p_abeClientInformation, p_commandListener, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BaseGameInitialization, :jm_init, [this, p_abeClientInformation, p_commandListener, p_level])
        l_resourceLoadingLevelFactory = ResourceLoadingLevelFactory.jm_getInstance()
        if (!JR.call(this, :jm_isGameInitialized, []) && (p_level == JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_ALL), :jm_getLevel, []))) do
            JR.call(this, :jm_setGameInitialized, [true])
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_init, [])
            JR.call(l_progressCanvas, :jm_addNormalPortion, [50, "Integers"])
            JR.call(PointFactory.jm_getInstance(), :jm_init, [])
            JR.call(l_progressCanvas, :jm_addNormalPortion, [50, "Points"])
            AngleFactory.jm_getInstance()
            JR.call(l_progressCanvas, :jm_addNormalPortion, [50, "Angles"])
            JR.call(this, :jm_initGame, [])
            JR.call(JR.aget(JR.get(this, :resourceInitializationArray), JR.get(this, :GAME_RESOURCES)), :jm_init, [])
        end
        JR.scall(BaseGameInitialization, :jm_resourceInitialization, [this, p_level])
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(BaseGameInitialization, :jm_init, [this, a1, a2, a3])


  def jm_initGame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end
end


