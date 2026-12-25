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
# package org.allbinary.image.opengles

defmodule OpenGLESImageExclusionUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isCustomScaling), do: MidpImage
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OpenGLESImageExclusionUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :EXCLUSION, nil)
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :EXCLUSION, "font")
        JR.rput(this, :list, BasicArrayListD.jnew())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    OpenGLESImageExclusionUtil.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_isCustomScaling(this, p_image) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_imageName = JR.call(p_image, :jm_getName, [])
        JR.lset(f, :isNormalScaling, ((JR.call(JR.get(this, :list), :jm_size, []) == 0) || String.starts_with?(l_imageName, JR.get(this, :EXCLUSION))))
        if JR.lget(f, :isNormalScaling) do
            throw({:jreturn, false})
        else
            l_size = JR.call(JR.get(this, :list), :jm_size, [])
            JR.lset(f, :name, nil)
            (jloop_n66779 = fn jloop_n66779, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :name, JR.call(JR.get(this, :list), :jm_get, [l_index]))
                if String.starts_with?(l_imageName, JR.lget(f, :name)) do
                    JR.lset(f, :isNormalScaling, true)
                end
                jloop_n66779.(jloop_n66779, JR.int32(l_index + 1))
              end
            end
            jloop_n66779.(jloop_n66779, 0))
        end
        if JR.lget(f, :isNormalScaling) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end
end


