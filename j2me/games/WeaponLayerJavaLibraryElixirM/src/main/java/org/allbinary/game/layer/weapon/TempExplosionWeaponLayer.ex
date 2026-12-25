# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon

defmodule TempExplosionWeaponLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SimpleWeaponLayer
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :weaponProperties, nil)
    JR.put(this, :timeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :weaponProperties, WeaponProperties.jnew(-1, -1, 0, 1000, JR.int16(0)))
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(0))
    nil
  end


  def jnew(p_name, p_movement, p_animationInterface, p_rectangle, p_viewPosition, p_timeDelay) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_timeDelay) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_movement, p_animationInterface, p_rectangle, p_viewPosition, p_timeDelay)
    this
  end

  def jinit(this, p_name, p_movement, p_animationInterface, p_rectangle, p_viewPosition, p_timeDelay) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_timeDelay) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        SimpleWeaponLayer.jinit(this, p_name, RemoteInfo.jstatic_REMOTE_INFO(), -1, p_movement, p_animationInterface, SimpleWeaponLayer.jm_createDestroyed(), p_rectangle, p_viewPosition)
        TempExplosionWeaponLayer.jinitfields(this)
        JR.put(JR.get(this, :timeDelayHelper), :delay, p_timeDelay)
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTime, [JR.get(GameTickTimeDelayHelperFactory.jm_getInstance(), :startTime)]) do
            JR.call(JR.call(this, :jm_getCollidableInferface, []), :jm_collide, [this, this])
            JR.rput(this, :totalDamage, JR.int32(JR.call(this, :jm_getInitDamage, []) + 1))
        end
        JR.scall(SimpleWeaponLayer, :jm_processTick, [this, p_allBinaryLayerManager])
    end)
  end
end


