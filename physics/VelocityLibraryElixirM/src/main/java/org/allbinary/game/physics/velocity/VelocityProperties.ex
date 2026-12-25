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
# package org.allbinary.game.physics.velocity

defmodule VelocityProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicVelocityProperties
  def jinterfaces(), do: [VelocityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_VELOCITY_PROPERTIES(), do: JR.static_get(__MODULE__, :NULL_VELOCITY_PROPERTIES, fn -> nil end)
  def jstatic_set_NULL_VELOCITY_PROPERTIES(value), do: JR.static_put(__MODULE__, :NULL_VELOCITY_PROPERTIES, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_VELOCITY_PROPERTIES, fn -> jstatic_set_NULL_VELOCITY_PROPERTIES(VelocityProperties.jnew(0, 0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :maxForwardVelocity, 0)
    JR.put(this, :maxReverseVelocity, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_maxForwardVelocity, p_maxReverseVelocity) when is_integer(p_maxForwardVelocity) and is_integer(p_maxReverseVelocity) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxForwardVelocity, p_maxReverseVelocity)
    this
  end

  def jinit(this, p_maxForwardVelocity, p_maxReverseVelocity) when is_integer(p_maxForwardVelocity) and is_integer(p_maxReverseVelocity) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicVelocityProperties.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setMaxForwardVelocity, [p_maxForwardVelocity])
        JR.call(this, :jm_setMaxReverseVelocity, [p_maxReverseVelocity])
    end)
  end


  def jm_getMaxForwardVelocity(this) do
    _ = this
    JR.get(this, :maxForwardVelocity)
  end


  def jm_setMaxForwardVelocity(this, p_maxForwardVelocity) when is_integer(p_maxForwardVelocity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxForwardVelocity, p_maxForwardVelocity)
    end)
  end

  def jm_setMaxForwardVelocity(this, a1), do: JR.scall(BasicVelocityProperties, :jm_setMaxForwardVelocity, [this, a1])


  def jm_getMaxReverseVelocity(this) do
    _ = this
    JR.get(this, :maxReverseVelocity)
  end


  def jm_setMaxReverseVelocity(this, p_maxReverseVelocity) when is_integer(p_maxReverseVelocity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxReverseVelocity, p_maxReverseVelocity)
    end)
  end

  def jm_setMaxReverseVelocity(this, a1), do: JR.scall(BasicVelocityProperties, :jm_setMaxReverseVelocity, [this, a1])


  def jm_limitMaxXYForwardVelocity(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_limitMaxXYVelocity, [JR.call(this, :jm_getMaxForwardVelocity, [])])
    end)
  end


  def jm_limitMaxXYReverseVelocity(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_limitMaxXYVelocity, [JR.call(this, :jm_getMaxReverseVelocity, [])])
    end)
  end


  def jm_limitMaxYForwardVelocity(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_limitMaxYVelocity, [JR.call(this, :jm_getMaxForwardVelocity, [])])
    end)
  end


  def jm_limitMaxYReverseVelocity(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_limitMaxYVelocity, [JR.call(this, :jm_getMaxReverseVelocity, [])])
    end)
  end


  def jm_limitMaxXForwardVelocity(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_limitMaxXVelocity, [JR.call(this, :jm_getMaxForwardVelocity, [])])
    end)
  end


  def jm_limitMaxXReverseVelocity(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_limitMaxXVelocity, [JR.call(this, :jm_getMaxReverseVelocity, [])])
    end)
  end


  def jm_isOverXYMaxForwardVelocity(this) do
    _ = this
    JR.call(this, :jm_isOverXYMaxVelocity, [JR.call(this, :jm_getMaxForwardVelocity, [])])
  end


  def jm_isOverXYMaxReverseVelocity(this) do
    _ = this
    JR.call(this, :jm_isOverXYMaxVelocity, [JR.call(this, :jm_getMaxReverseVelocity, [])])
  end


  def jm_limitXYToForwardAndReverseMaxVelocity(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_limitMaxXYForwardVelocity, [])
        JR.call(this, :jm_limitMaxXYReverseVelocity, [])
    end)
  end


  def jm_limitMaxXYVelocity(this, p_maxVelocity) when is_integer(p_maxVelocity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_limitMaxXVelocity, [p_maxVelocity])
        JR.call(this, :jm_limitMaxYVelocity, [p_maxVelocity])
    end)
  end

  def jm_limitMaxXYVelocity(this, a1), do: JR.scall(BasicVelocityProperties, :jm_limitMaxXYVelocity, [this, a1])


  def jm_limitMaxPositiveYVelocity(this, p_maxVelocity) when is_integer(p_maxVelocity) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :velocityYBasicDecimal), :jm_getUnscaled, []) > p_maxVelocity) do
            JR.call(JR.get(this, :velocityYBasicDecimal), :jm_setint, [p_maxVelocity])
        end
    end)
  end

  def jm_limitMaxPositiveYVelocity(this, a1), do: JR.scall(BasicVelocityProperties, :jm_limitMaxPositiveYVelocity, [this, a1])


  def jm_limitMaxNegativeYVelocity(this, p_maxVelocity) when is_integer(p_maxVelocity) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :velocityYBasicDecimal), :jm_getUnscaled, []) < JR.int32(-p_maxVelocity)) do
            JR.call(JR.get(this, :velocityYBasicDecimal), :jm_setint, [JR.int32(-p_maxVelocity)])
        end
    end)
  end

  def jm_limitMaxNegativeYVelocity(this, a1), do: JR.scall(BasicVelocityProperties, :jm_limitMaxNegativeYVelocity, [this, a1])


  def jm_limitMaxYVelocity(this, p_maxVelocity) when is_integer(p_maxVelocity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_limitMaxPositiveYVelocity, [p_maxVelocity])
        JR.call(this, :jm_limitMaxNegativeYVelocity, [p_maxVelocity])
    end)
  end

  def jm_limitMaxYVelocity(this, a1), do: JR.scall(BasicVelocityProperties, :jm_limitMaxYVelocity, [this, a1])


  def jm_limitMaxXVelocity(this, p_maxVelocity) when is_integer(p_maxVelocity) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :velocityXBasicDecimal), :jm_getUnscaled, []) > p_maxVelocity) do
            JR.call(JR.get(this, :velocityXBasicDecimal), :jm_setint, [p_maxVelocity])
        end
        if (JR.call(JR.get(this, :velocityXBasicDecimal), :jm_getUnscaled, []) < JR.int32(-p_maxVelocity)) do
            JR.call(JR.get(this, :velocityXBasicDecimal), :jm_setint, [JR.int32(-p_maxVelocity)])
        end
    end)
  end

  def jm_limitMaxXVelocity(this, a1), do: JR.scall(BasicVelocityProperties, :jm_limitMaxXVelocity, [this, a1])


  def jm_isOverXYMaxVelocity(this, p_maxVelocity) when is_integer(p_maxVelocity) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :velocityXBasicDecimal), :jm_getUnscaled, []) > p_maxVelocity) do
            throw({:jreturn, true})
        end
        if (JR.call(JR.get(this, :velocityXBasicDecimal), :jm_getUnscaled, []) < JR.int32(-p_maxVelocity)) do
            throw({:jreturn, true})
        end
        if (JR.call(JR.get(this, :velocityYBasicDecimal), :jm_getUnscaled, []) > p_maxVelocity) do
            throw({:jreturn, true})
        end
        if (JR.call(JR.get(this, :velocityYBasicDecimal), :jm_getUnscaled, []) < JR.int32(-p_maxVelocity)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_isOverXYMaxVelocity(this, a1), do: JR.scall(BasicVelocityProperties, :jm_isOverXYMaxVelocity, [this, a1])


  def jm_setVelocityi(this, p_magnitude, p_angle, p_otherAngle) when is_integer(p_magnitude) and is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicVelocityProperties, :jm_setVelocityi, [this, p_magnitude, p_angle, p_otherAngle])
        JR.call(this, :jm_limitXYToForwardAndReverseMaxVelocity, [])
    end)
  end

  def jm_setVelocityi(this, a1, a2, a3), do: JR.scall(BasicVelocityProperties, :jm_setVelocityi, [this, a1, a2, a3])


  def jm_addVelocityi(this, p_magnitude, p_angle, p_otherAngle) when is_integer(p_magnitude) and is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicVelocityProperties, :jm_addVelocityi, [this, p_magnitude, p_angle, p_otherAngle])
        JR.call(this, :jm_limitXYToForwardAndReverseMaxVelocity, [])
    end)
  end

  def jm_addVelocityi(this, a1, a2, a3), do: JR.scall(BasicVelocityProperties, :jm_addVelocityi, [this, a1, a2, a3])
end


