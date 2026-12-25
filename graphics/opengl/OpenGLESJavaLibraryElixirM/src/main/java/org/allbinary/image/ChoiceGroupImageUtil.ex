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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ChoiceGroupImageUtil.jnew()) end)
    end)
    nil
  end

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
    JR.class_init(__MODULE__)
    ChoiceGroupImageUtil.jstatic_instance()
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        l_choiceGroupFactory = ChoiceGroupImageFactory.jm_getInstance()
        l_imageArray = JR.call(l_choiceGroupFactory, :jm_getImageArray, [])
        if JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            l_preResourceImageUtil = PreResourceImageUtil.jm_getInstance()
            l_size = JR.alength(l_imageArray)
            (jloop_n68671 = fn jloop_n68671, l_index ->
              if (l_index < l_size) do
                JR.aset(l_imageArray, l_index, JR.call(l_preResourceImageUtil, :jm_encapsulate, [JR.aget(l_imageArray, l_index)]))
                jloop_n68671.(jloop_n68671, JR.int32(l_index + 1))
              end
            end
            jloop_n68671.(jloop_n68671, 0))
            JR.call(l_choiceGroupFactory, :jm_init, [l_imageArray])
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
      _ = nil
        l_features = Features.jm_getInstance()
        l_choiceGroupFactory = ChoiceGroupImageFactory.jm_getInstance()
        l_imageArray = JR.call(l_choiceGroupFactory, :jm_getImageArray, [])
        if JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            l_preResourceImageUtil = PreResourceImageUtil.jm_getInstance()
            l_size = JR.alength(l_imageArray)
            (jloop_n69175 = fn jloop_n69175, l_index ->
              if (l_index < l_size) do
                JR.call(l_preResourceImageUtil, :jm_updateGL, [p_gl, JR.aget(l_imageArray, l_index)])
                jloop_n69175.(jloop_n69175, JR.int32(l_index + 1))
              end
            end
            jloop_n69175.(jloop_n69175, 0))
        end
        JR.call(l_choiceGroupFactory, :jm_init, [l_imageArray])
    end)
  end

  def jm_update__LGraphics_2(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        l_choiceGroupFactory = ChoiceGroupImageFactory.jm_getInstance()
        l_imageArray = JR.call(l_choiceGroupFactory, :jm_getImageArray, [])
        if JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            l_preResourceImageUtil = PreResourceImageUtil.jm_getInstance()
            l_size = JR.alength(l_imageArray)
            (jloop_n69682 = fn jloop_n69682, l_index ->
              if (l_index < l_size) do
                JR.call(l_preResourceImageUtil, :jm_update, [p_graphics, JR.aget(l_imageArray, l_index)])
                jloop_n69682.(jloop_n69682, JR.int32(l_index + 1))
              end
            end
            jloop_n69682.(jloop_n69682, 0))
        end
        JR.call(l_choiceGroupFactory, :jm_init, [l_imageArray])
    end)
  end

end


