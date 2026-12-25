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
# package org.allbinary.game.layer.hud.basic

defmodule ImageHealthGraphic do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HealthGraphic
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :image, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_animationInterface, p_healthInterface, p_location, p_direction) when is_integer(p_location) and is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterface, p_healthInterface, p_location, p_direction)
    this
  end

  def jinit(this, p_animationInterface, p_healthInterface, p_location, p_direction) when is_integer(p_location) and is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HealthGraphic.jinit(this, p_animationInterface, p_healthInterface, p_location, p_direction)
        ImageHealthGraphic.jinitfields(this)
        JR.rput(this, :image, JR.anew(JR.call(JR.get(this, :healthInterface), :jm_getMaxHealth, []), nil))
        l_imageCacheFactory = ImageCacheFactory.jm_getInstance()
        (jloop_n68168 = fn jloop_n68168, l_numOfHealth ->
          if (l_numOfHealth <= JR.get(this, :max)) do
            JR.aset(JR.get(this, :image), l_numOfHealth, JR.call(l_imageCacheFactory, :jm_get, [this, JR.int32(l_numOfHealth + JR.int32(1 * 10)), 10]))
            jloop_n68168.(jloop_n68168, JR.int32(l_numOfHealth + 1))
          end
        end
        jloop_n68168.(jloop_n68168, 0))
        (jloop_n68326 = fn jloop_n68326, l_numOfHealth ->
          if (l_numOfHealth <= JR.get(this, :max)) do
            (jloop_n68334 = fn jloop_n68334, l_index ->
              if (l_index < l_numOfHealth) do
                JR.call(JR.get(this, :animationInterface), :jm_paint, [JR.call(JR.aget(JR.get(this, :image), l_numOfHealth), :jm_getGraphics, []), JR.int32(l_numOfHealth * 10), 0])
                jloop_n68334.(jloop_n68334, JR.int32(l_index + 1))
              end
            end
            jloop_n68334.(jloop_n68334, 0))
            jloop_n68326.(jloop_n68326, JR.int32(l_numOfHealth + 1))
          end
        end
        jloop_n68326.(jloop_n68326, 0))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_drawImage, [JR.aget(JR.get(this, :image), JR.get(this, :max)), JR.get(this, :x), JR.get(this, :y), Anchor.jstatic_TOP_LEFT()])
    end)
  end
end


