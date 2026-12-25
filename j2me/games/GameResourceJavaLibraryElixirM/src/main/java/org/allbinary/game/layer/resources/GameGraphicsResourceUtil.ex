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
# package org.allbinary.game.layer.resources

defmodule GameGraphicsResourceUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getStringForFeature), do: GraphicsFeature
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :SPRITE, nil)
    JR.put(this, :QUARTER, nil)
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :SPRITE, "_sprite")
        JR.rput(this, :QUARTER, "_quarter")
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (GameGraphicsResourceUtil.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GameGraphicsResourceUtil.jstatic_set_instance(GameGraphicsResourceUtil.jnew())
        end
        throw({:jreturn, GameGraphicsResourceUtil.jstatic_instance()})
    end)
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
        try do
            JR.rput(this, :name, __MODULE__.jm_getString(this))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_graphicsFeatureFactory = GraphicsFeatureFactory.jm_getInstance()
        JR.lset(f, :graphicsFeature, JR.get(l_graphicsFeatureFactory, :NONE))
        l_features = Features.jm_getInstance()
        if JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_TO_ARRAY_GRAPHICS)]) do
            JR.lset(f, :graphicsFeature, JR.get(l_graphicsFeatureFactory, :IMAGE_TO_ARRAY_GRAPHICS))
        else
            if JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :SPRITE_FULL_GRAPHICS)]) do
            JR.lset(f, :graphicsFeature, JR.get(l_graphicsFeatureFactory, :SPRITE_FULL_GRAPHICS))
        else
            if JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :SPRITE_QUARTER_ROTATION_GRAPHICS)]) do
            JR.lset(f, :graphicsFeature, JR.get(l_graphicsFeatureFactory, :SPRITE_QUARTER_ROTATION_GRAPHICS))
        else
            if JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_ROTATION_ON_THE_FLY)]) do
            JR.lset(f, :graphicsFeature, JR.get(l_graphicsFeatureFactory, :IMAGE_ROTATION_ON_THE_FLY))
        end
        end
        end
        end
        throw({:jreturn, JR.call(this, :jm_getStringForFeature, [JR.lget(f, :graphicsFeature)])})
    end)
  end


  def jm_getStringForFeature(this, p_graphicsFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_graphicsFeatureFactory = GraphicsFeatureFactory.jm_getInstance()
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        l_features = Features.jm_getInstance()
        if JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :VECTOR_GRAPHICS)]) do
            nil
        else
            if JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_GRAPHICS)]) do
            if ((p_graphicsFeature == JR.get(l_graphicsFeatureFactory, :IMAGE_TO_ARRAY_GRAPHICS)) || (p_graphicsFeature == JR.get(l_graphicsFeatureFactory, :IMAGE_ROTATION_ON_THE_FLY))) do
                nil
            else
                if (p_graphicsFeature == JR.get(l_graphicsFeatureFactory, :SPRITE_FULL_GRAPHICS)) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPRITE)])
            else
                if (p_graphicsFeature == JR.get(l_graphicsFeatureFactory, :SPRITE_QUARTER_ROTATION_GRAPHICS)) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :QUARTER)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPRITE)])
            else
                throw({:jexception, JR.exception("Exception", "None/Unknown Sub Image Resource Type Specified")})
            end
            end
            end
        else
            if JR.call(OpenGLFeatureUtil.jm_getInstance(), :jm_isAnyThreed, []) do
            JR.call(l_stringBuffer, :jm_append, [JR.get(CanvasStrings.jm_getInstance(), :OBJ_MODEL)])
        else
            throw({:jexception, JR.exception("Exception", "None/Unknown Main Image Resource Type Specified")})
        end
        end
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end
end


