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
# package org.allbinary.animation.special

defmodule TitleAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SpecialAnimation
  def jstatic_method?(:jm_createAnimation, 6), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :systemWrapper, nil)
    JR.put(this, :deltaX, 0.0)
    JR.put(this, :deltaY, 0.0)
    JR.put(this, :deltaZ, 0.0)
    JR.put(this, :basicColorArray, nil)
    JR.put(this, :dxArray, nil)
    JR.put(this, :dyArray, nil)
    JR.put(this, :widthP, 0)
    JR.put(this, :animationInterfaceArray, nil)
    JR.put(this, :sizeP, 0)
    JR.put(this, :y, 0)
    JR.put(this, :lastFrameStartTime, 0)
    JR.put(this, :displayInfoSingleton, nil)
    JR.put(this, :CLEAR_COLOR, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :systemWrapper, ABSystemWrapper.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :CLEAR_COLOR, JR.get(BasicColorFactory.jm_getInstance(), :CLEAR_COLOR))
    nil
  end


  def jm_createAnimation(p_animationInterfaceArray, p_basicColorArray, p_dxArray, p_dyArray, p_y, p_width) when is_integer(p_y) and is_integer(p_width) do
    TitleAnimation.jnew(p_animationInterfaceArray, p_basicColorArray, p_dxArray, p_dyArray, p_y, p_width, IndexedAnimationBehavior.jnew(1, 250))
  end

  def jm_createAnimation(a1, a2, a3, a4, a5, a6), do: JR.scall(SpecialAnimation, :jm_createAnimation, [a1, a2, a3, a4, a5, a6])


  def jnew(p_animationInterfaceArray, p_basicColorArray, p_dxArray, p_dyArray, p_y, p_width, p_animationBehavior) when is_integer(p_y) and is_integer(p_width) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterfaceArray, p_basicColorArray, p_dxArray, p_dyArray, p_y, p_width, p_animationBehavior)
    this
  end

  def jinit(this, p_animationInterfaceArray, p_basicColorArray, p_dxArray, p_dyArray, p_y, p_width, p_animationBehavior) when is_integer(p_y) and is_integer(p_width) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        SpecialAnimation.jinit(this, p_animationBehavior)
        TitleAnimation.jinitfields(this)
        JR.put(this, :lastFrameStartTime, JR.call(JR.get(this, :systemWrapper), :jm_currentTimeMillis, []))
        JR.rput(this, :animationInterfaceArray, p_animationInterfaceArray)
        JR.put(this, :sizeP, JR.alength(JR.get(this, :animationInterfaceArray)))
        JR.rput(this, :basicColorArray, p_basicColorArray)
        JR.rput(this, :dxArray, p_dxArray)
        JR.rput(this, :dyArray, p_dyArray)
        JR.put(this, :y, p_y)
        JR.put(this, :widthP, p_width)
        JR.call(this, :jm_reset, [])
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_currentTime = JR.call(JR.get(this, :systemWrapper), :jm_currentTimeMillis, [])
        l_totalTimeElapsed = JR.int64(l_currentTime - JR.get(this, :lastFrameStartTime))
        l_indexedAnimationBehavior = JR.call(this, :jm_getAnimationBehavior, [])
        if (l_totalTimeElapsed > JR.get(l_indexedAnimationBehavior, :frameDelayTime)) do
            JR.call(this, :jm_previousFrame, [])
            JR.put(this, :lastFrameStartTime, l_currentTime)
        end
        if (JR.call(JR.aget(JR.get(this, :animationInterfaceArray), 0), :jm_getFrame, []) == 0) do
            JR.postinc(l_indexedAnimationBehavior, :loopIndex, 1, :int32)
        end
    end)
  end


  def jm_isComplete(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_indexedAnimationBehavior = JR.call(this, :jm_getAnimationBehavior, [])
        if (((JR.get(l_indexedAnimationBehavior, :loopTotal) == -1) || (JR.get(l_indexedAnimationBehavior, :loopIndex) < JR.get(l_indexedAnimationBehavior, :loopTotal))) || (JR.call(this, :jm_getFrame, []) != 0)) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end


  def jm_setSequence(this, p_sequence) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getSequence(this) do
    _ = this
    PrimitiveIntUtil.jm_getArrayInstance()
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :animationInterfaceArray), 0), :jm_getSize, [])
  end


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :animationInterfaceArray), 0), :jm_getFrame, [])
  end


  def jm_setFrame(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n71421 = fn jloop_n71421, l_index ->
          if (l_index < JR.get(this, :sizeP)) do
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), l_index), :jm_setFrame, [p_frame])
            jloop_n71421.(jloop_n71421, JR.int32(l_index + 1))
          end
        end
        jloop_n71421.(jloop_n71421, 0))
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(SpecialAnimation, :jm_setFrame, [this, a1])


  def jm_setLastFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setFrame, [JR.int32(JR.call(this, :jm_getSize, []) - 1)])
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setLastFrame, [])
        l_indexedAnimationBehavior = (JR.call(this, :jm_getAnimationBehavior, []))
        JR.call(l_indexedAnimationBehavior, :jm_reset, [])
    end)
  end


  def jm_previousFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n71813 = fn jloop_n71813, l_index ->
          if (l_index < JR.get(this, :sizeP)) do
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), l_index), :jm_previousFrame, [])
            jloop_n71813.(jloop_n71813, JR.int32(l_index + 1))
          end
        end
        jloop_n71813.(jloop_n71813, 0))
    end)
  end


  def jm_paintFrameXY(this, p_graphics, p_frame, p_x, p_y) when is_integer(p_frame) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setFrame, [p_frame])
        JR.call(this, :jm_paintXY, [p_graphics, p_x, p_y])
    end)
  end

  def jm_paintFrameXY(this, a1, a2, a3, a4), do: JR.scall(SpecialAnimation, :jm_paintFrameXY, [this, a1, a2, a3, a4])


  def jm_paintXY(this, p_graphics, p_ax, p_ay) when is_integer(p_ax) and is_integer(p_ay) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :x, 0)
        if (JR.get(this, :widthP) != J.Integer.jstatic_MIN_VALUE()) do
            JR.lset(f, :x, (div((JR.int32(JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastWidth, []) - JR.get(this, :widthP))), 2)))
        end
        JR.lset(f, :deltaX, 0)
        JR.lset(f, :deltaY, 0)
        (jloop_n72396 = fn jloop_n72396, l_index ->
          if (l_index < JR.get(this, :sizeP)) do
            JR.lset(f, :deltaX, JR.int32(JR.aget(JR.get(this, :dxArray), l_index) + JR.lget(f, :x)))
            JR.lset(f, :deltaY, JR.int32(JR.aget(JR.get(this, :dyArray), l_index) + JR.get(this, :y)))
            if (JR.aget(JR.get(this, :basicColorArray), l_index) != JR.get(this, :CLEAR_COLOR)) do
                JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.aget(JR.get(this, :basicColorArray), l_index)])
            end
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), l_index), :jm_paintXY, [p_graphics, JR.lget(f, :deltaX), JR.lget(f, :deltaY)])
            jloop_n72396.(jloop_n72396, JR.int32(l_index + 1))
          end
        end
        jloop_n72396.(jloop_n72396, 0))
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(SpecialAnimation, :jm_paintXY, [this, a1, a2, a3])
end


