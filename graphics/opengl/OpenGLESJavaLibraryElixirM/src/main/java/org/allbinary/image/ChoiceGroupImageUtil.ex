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

defmodule ChoiceGroupImageUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ChoiceGroupImageUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, ChoiceGroupImageUtil.jstatic_instance()})
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :features, Features.jm_getInstance())
        JR.lset(f, :choiceGroupFactory, ChoiceGroupImageFactory.jm_getInstance())
        JR.lset(f, :imageArray, JR.call(JR.lget(f, :choiceGroupFactory), :jm_getImageArray, []))
        if JR.call(JR.lget(f, :features), :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            JR.lset(f, :preResourceImageUtil, PreResourceImageUtil.jm_getInstance())
            JR.lset(f, :size, JR.alength(JR.lget(f, :imageArray)))
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.aset(JR.lget(f, :imageArray), JR.lget(f, :index), JR.call(JR.lget(f, :preResourceImageUtil), :jm_encapsulate, [JR.aget(JR.lget(f, :imageArray), JR.lget(f, :index))]))
            end)
            JR.call(JR.lget(f, :choiceGroupFactory), :jm_init, [JR.lget(f, :imageArray)])
        end
    end)
  end


  def jm_update(this, p_gl) do
    cond do
      JR.instance_of(p_gl, GL) -> jm_update__LGL_2(this, p_gl)
      true -> jm_update__LGraphics_2(this, p_gl)
    end
  end

  # Java overload update(Graphics graphics) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_update__LGL_2(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        JR.lset(f, :features, Features.jm_getInstance())
        JR.lset(f, :choiceGroupFactory, ChoiceGroupImageFactory.jm_getInstance())
        JR.lset(f, :imageArray, JR.call(JR.lget(f, :choiceGroupFactory), :jm_getImageArray, []))
        if JR.call(JR.lget(f, :features), :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            JR.lset(f, :preResourceImageUtil, PreResourceImageUtil.jm_getInstance())
            JR.lset(f, :size, JR.alength(JR.lget(f, :imageArray)))
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.call(JR.lget(f, :preResourceImageUtil), :jm_updateGL, [JR.lget(f, :gl), JR.aget(JR.lget(f, :imageArray), JR.lget(f, :index))])
            end)
        end
        JR.call(JR.lget(f, :choiceGroupFactory), :jm_init, [JR.lget(f, :imageArray)])
    end)
  end

  def jm_update__LGraphics_2(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :features, Features.jm_getInstance())
        JR.lset(f, :choiceGroupFactory, ChoiceGroupImageFactory.jm_getInstance())
        JR.lset(f, :imageArray, JR.call(JR.lget(f, :choiceGroupFactory), :jm_getImageArray, []))
        if JR.call(JR.lget(f, :features), :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            JR.lset(f, :preResourceImageUtil, PreResourceImageUtil.jm_getInstance())
            JR.lset(f, :size, JR.alength(JR.lget(f, :imageArray)))
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.call(JR.lget(f, :preResourceImageUtil), :jm_update, [JR.lget(f, :graphics), JR.aget(JR.lget(f, :imageArray), JR.lget(f, :index))])
            end)
        end
        JR.call(JR.lget(f, :choiceGroupFactory), :jm_init, [JR.lget(f, :imageArray)])
    end)
  end

end


