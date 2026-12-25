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
# package org.allbinary.animation.image.LazyImageRotationAnimation

defmodule ActualRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RotationAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :animationBehavior, nil)
    JR.put(this, :lazyImageRotationAnimation, nil)
    JR.put(this, :index, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jouter, p_lazyImageRotationAnimation, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_lazyImageRotationAnimation, p_animationBehavior)
    this
  end

  def jinit(this, p_jouter, p_lazyImageRotationAnimation, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RotationAnimation.jinit(this, AngleInfo.jm_getInstance(JR.get(AngleFactory.jm_getInstance(), :QUARTER_TOTAL_ANGLE)), CircularIndexUtil.jm_createInstance(4), p_animationBehavior)
        ActualRotationAnimation.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :animationBehavior, p_animationBehavior)
        JR.rput(this, :lazyImageRotationAnimation, p_lazyImageRotationAnimation)
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :index, p_index)
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(RotationAnimation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    JR.get(this, :index)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(ImageCacheFactory.jm_getInstance(), :jm_insertFirst, [JR.get(this, :jouter)])
            JR.rput(JR.get(this, :lazyImageRotationAnimation), :animation, JR.get(JR.get(this, :lazyImageRotationAnimation), :NULL_INDEX_ANIMATION))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_logUtil = LogUtil.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(RotationAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(ImageCacheFactory.jm_getInstance(), :jm_insertFirst, [JR.get(this, :jouter)])
            JR.rput(JR.get(this, :lazyImageRotationAnimation), :animation, JR.get(JR.get(this, :lazyImageRotationAnimation), :NULL_INDEX_ANIMATION))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_logUtil = LogUtil.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(RotationAnimation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])
end


