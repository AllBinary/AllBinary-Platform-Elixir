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
# package org.allbinary.animation.image

defmodule LazyImageRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RotationAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: GL
  def jparam_type(:jm_changeBasicColor), do: BasicColor
  def jparam_type(_), do: nil

def jstatic_SET_REAL_ANIMATION(), do: "setRealAnimation"
  def jstatic_set_SET_REAL_ANIMATION(value), do: JR.static_put(__MODULE__, :SET_REAL_ANIMATION, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :layoutIndex, 0)
    JR.put(this, :instanceId, 0)
    JR.put(this, :animationInterfaceFactoryInterface, nil)
    JR.put(this, :NULL_INDEX_ANIMATION, nil)
    JR.put(this, :animation, nil)
    JR.put(this, :scaleProperties, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        JR.rput(this, :scaleProperties, ScaleProperties.jstatic_instance())
    nil
  end


  def jnew(p_layoutIndex, p_instanceId, p_scaleProperties, p_animationInterfaceFactoryInterface, p_animationBehavior) when is_integer(p_layoutIndex) and is_integer(p_instanceId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layoutIndex, p_instanceId, p_scaleProperties, p_animationInterfaceFactoryInterface, p_animationBehavior)
    this
  end

  def jinit(this, p_layoutIndex, p_instanceId, p_scaleProperties, p_animationInterfaceFactoryInterface, p_animationBehavior) when is_integer(p_layoutIndex) and is_integer(p_instanceId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RotationAnimation.jinit(this, AngleInfo.jm_getInstance(JR.get(AngleFactory.jm_getInstance(), :QUARTER_TOTAL_ANGLE)), CircularIndexUtil.jm_createInstance(4), p_animationBehavior)
        LazyImageRotationAnimation.jinitfields(this)
        JR.put(this, :layoutIndex, p_layoutIndex)
        JR.put(this, :instanceId, p_instanceId)
        JR.rput(this, :animationInterfaceFactoryInterface, p_animationInterfaceFactoryInterface)
        l_imageCache = ImageCacheFactory.jm_getInstance()
        JR.call(l_imageCache, :jm_add, [this])
        JR.rput(this, :scaleProperties, p_scaleProperties)
        JR.rput(this, :NULL_INDEX_ANIMATION, JR.call(NullRotationAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        JR.rput(this, :animation, ActualRotationAnimation.jnew(this, this, p_animationBehavior))
    end)
  end


  def jm_setRealAnimation(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_animation = JR.get(this, :animation)
            JR.call(JR.get(this, :animationInterfaceFactoryInterface), :jm_setInitialScale, [JR.get(this, :scaleProperties)])
            JR.rput(this, :animation, JR.call(JR.get(this, :animationInterfaceFactoryInterface), :jm_getInstance, [JR.get(this, :instanceId)]))
            JR.call(JR.get(this, :animation), :jm_setState, [l_animation])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, LazyImageRotationAnimation.jstatic_SET_REAL_ANIMATION(), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setScale(this, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_setScale, [p_scaleX, p_scaleY])
    end)
  end

  def jm_setScale(this, a1, a2), do: JR.scall(RotationAnimation, :jm_setScale, [this, a1, a2])


  def jm_getAnimationBehavior(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getAnimationBehavior, [])
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_set, [p_gl])
    end)
  end


  def jm_setAlpha(this, p_alpha) when is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_setAlpha, [p_alpha])
    end)
  end

  def jm_setAlpha(this, a1), do: JR.scall(RotationAnimation, :jm_setAlpha, [this, a1])


  def jm_setDx(this, p_dx) when is_integer(p_dx) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_setDx, [p_dx])
    end)
  end

  def jm_setDx(this, a1), do: JR.scall(RotationAnimation, :jm_setDx, [this, a1])


  def jm_setDy(this, p_dy) when is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_setDy, [p_dy])
    end)
  end

  def jm_setDy(this, a1), do: JR.scall(RotationAnimation, :jm_setDy, [this, a1])


  def jm_setMaxScale(this, p_maxScaleX, p_maxScaleY) when is_number(p_maxScaleX) and is_number(p_maxScaleY) do
    p_maxScaleX = JR.f32(p_maxScaleX)
    p_maxScaleY = JR.f32(p_maxScaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_setMaxScale, [p_maxScaleX, p_maxScaleY])
    end)
  end

  def jm_setMaxScale(this, a1, a2), do: JR.scall(RotationAnimation, :jm_setMaxScale, [this, a1, a2])


  def jm_nextRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rotationAnimation = (JR.get(this, :animation))
        JR.call(l_rotationAnimation, :jm_nextRotation, [])
    end)
  end


  def jm_previousRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rotationAnimation = (JR.get(this, :animation))
        JR.call(l_rotationAnimation, :jm_previousRotation, [])
    end)
  end


  def jm_nextRotationX(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rotationAnimation = (JR.get(this, :animation))
        JR.call(l_rotationAnimation, :jm_nextRotationX, [])
    end)
  end


  def jm_previousRotationX(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rotationAnimation = (JR.get(this, :animation))
        JR.call(l_rotationAnimation, :jm_previousRotationX, [])
    end)
  end


  def jm_nextRotationZ(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rotationAnimation = (JR.get(this, :animation))
        JR.call(l_rotationAnimation, :jm_nextRotationZ, [])
    end)
  end


  def jm_previousRotationZ(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rotationAnimation = (JR.get(this, :animation))
        JR.call(l_rotationAnimation, :jm_previousRotationZ, [])
    end)
  end


  def jm_changeBasicColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_changeBasicColor, [p_basicColor])
    end)
  end


  def jm_getBasicColorP(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getBasicColorP, [])
  end


  def jm_getChangeBasicColor(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getChangeBasicColor, [])
  end


  def jm_getChangeColor(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getChangeColor, [])
  end


  def jm_getColor(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getColor, [])
  end


  def jm_getDx(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getDx, [])
  end


  def jm_getDy(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getDy, [])
  end


  def jm_isThreed(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_isThreed, [])
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_nextFrame, [])
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_reset, [])
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_setFrame, [p_index])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(RotationAnimation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getFrame, [])
  end


  def jm_getAnimationSize(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getAnimationSize, [])
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getSize, [])
  end


  def jm_previousFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_previousFrame, [])
    end)
  end


  def jm_isLastFrame(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_isLastFrame, [])
  end


  def jm_setSequence(this, p_sequence) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_setSequence, [p_sequence])
    end)
  end


  def jm_getSequence(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getSequence, [])
  end


  def jm_getWidth(this) do
    _ = this
    JR.call(JR.get(this, :animation), :jm_getWidth, [])
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :animation), :jm_paintXY, [p_graphics, p_x, p_y])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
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
            JR.call(JR.get(this, :animation), :jm_paintThreedXYZ, [p_graphics, p_x, p_y, p_z])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(RotationAnimation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_image = JR.call(JR.get(this, :animationInterfaceFactoryInterface), :jm_getImage, [])
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.scall(RotationAnimation, :jm_toString, [this])]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.call(l_image, :jm_getName, [])]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_appendint, [JR.int32(JR.call(l_image, :jm_getWidth, []))]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_appendint, [JR.call(l_image, :jm_getHeight, [])]), :jm_toString, [])})
    end)
  end
end


