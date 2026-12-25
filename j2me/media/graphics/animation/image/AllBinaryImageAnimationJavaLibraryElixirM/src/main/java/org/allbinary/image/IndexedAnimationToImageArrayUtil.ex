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
# package org.allbinary.image

defmodule IndexedAnimationToImageArrayUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance(p_width, p_height, p_sequentialAnimationInterface) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = nil
        l_size = JR.call(p_sequentialAnimationInterface, :jm_getAnimationSize, [])
        l_imageArray = JR.anew(l_size, nil)
        (jloop_n67936 = fn jloop_n67936, l_index ->
          if (l_index < l_size) do
            JR.call(p_sequentialAnimationInterface, :jm_setFrame, [l_index])
            JR.aset(l_imageArray, l_index, JR.call(AnimationFrameToImageUtil.jm_getInstance(), :jm_getInstanceWH, [p_width, p_height, p_sequentialAnimationInterface]))
            jloop_n67936.(jloop_n67936, JR.int32(l_index + 1))
          end
        end
        jloop_n67936.(jloop_n67936, 0))
        throw({:jreturn, l_imageArray})
    end)
  end
end


