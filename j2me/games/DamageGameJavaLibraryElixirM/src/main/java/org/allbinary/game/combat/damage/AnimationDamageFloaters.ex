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
# package org.allbinary.game.combat.damage

defmodule AnimationDamageFloaters do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DamageFloaters
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :layerInterface, nil)
    JR.put(this, :animationInterfaceArray, nil)
    JR.put(this, :circularIndexUtil, nil)
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
    nil
  end


  def jnew(p_layerInterface, p_animationInterfaceArray, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerInterface, p_animationInterfaceArray, p_dx, p_dy)
    this
  end

  def jinit(this, p_layerInterface, p_animationInterfaceArray, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      DamageFloaters.jinit(this)
      jinitfields(this)
        JR.rput(this, :animationInterfaceArray, p_animationInterfaceArray)
        (jloop_n71523 = fn jloop_n71523, l_index ->
          if (l_index >= 0) do
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), l_index), :jm_setFrame, [JR.int32(JR.call(JR.aget(JR.get(this, :animationInterfaceArray), l_index), :jm_getSize, []) - 1)])
            jloop_n71523.(jloop_n71523, JR.int32(l_index - 1))
          end
        end
        jloop_n71523.(jloop_n71523, JR.int32(JR.alength(JR.get(this, :animationInterfaceArray)) - 1)))
        JR.rput(this, :layerInterface, p_layerInterface)
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(JR.alength(JR.get(this, :animationInterfaceArray))))
        JR.put(this, :dx, p_dx)
        JR.put(this, :dy, p_dy)
    end)
  end


  def jm_add(this, p_damage) when is_integer(p_damage) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_i = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), l_i), :jm_setFrame, [0])
        JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
    end)
  end

  def jm_add(this, a1), do: JR.scall(DamageFloaters, :jm_add, [this, a1])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_viewPosition = JR.call(JR.get(this, :layerInterface), :jm_getViewPosition, [])
            l_x = JR.call(l_viewPosition, :jm_getX, [])
            l_y = JR.call(l_viewPosition, :jm_getY, [])
            (jloop_n72251 = fn jloop_n72251, l_index ->
              if (l_index < JR.alength(JR.get(this, :animationInterfaceArray))) do
                l_animationInterface = JR.aget(JR.get(this, :animationInterfaceArray), l_index)
                if (JR.call(l_animationInterface, :jm_getFrame, []) < JR.int32(JR.call(l_animationInterface, :jm_getAnimationSize, []) - 1)) do
                    l_delta = JR.int32(JR.call(l_animationInterface, :jm_getFrame, []) * 20)
                    JR.call(l_animationInterface, :jm_paintXY, [p_graphics, JR.int32(l_x + JR.get(this, :dx)), JR.int32(JR.int32(l_y - l_delta) + JR.get(this, :dy))])
                    JR.call(l_animationInterface, :jm_nextFrame, [])
                end
                jloop_n72251.(jloop_n72251, JR.int32(l_index + 1))
              end
            end
            jloop_n72251.(jloop_n72251, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            l_canvasStrings = CanvasStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_canvasStrings, :PAINT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


