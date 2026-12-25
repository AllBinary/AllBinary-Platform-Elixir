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
# package org.allbinary.animation

defmodule FeaturedAnimationInterfaceFactoryInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: FeaturedResourceFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getRectangle), do: String
  def jparam_type(:jm_getProcedural), do: String
  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_getBasicAnimationInterfaceFactoryInstance), do: String
  def jparam_type(_), do: nil

def jstatic_INSTANCE(), do: JR.static_get(__MODULE__, :INSTANCE, fn -> nil end)
  def jstatic_set_INSTANCE(value), do: JR.static_put(__MODULE__, :INSTANCE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :INSTANCE, fn -> jstatic_set_INSTANCE(FeaturedAnimationInterfaceFactoryInterfaceFactory.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      FeaturedResourceFactory.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    FeaturedAnimationInterfaceFactoryInterfaceFactory.jstatic_INSTANCE()
  end


  def jm_getRectangle(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    _ = this
    JR.call(this, :jm_getRectangleXY, [p_resource, 0, 0])
  end

  def jm_getRectangle(this, a1), do: JR.scall(FeaturedResourceFactory, :jm_getRectangle, [this, a1])


  def jm_getRectangleXY(this, p_resource, p_x, p_y) when (is_binary(p_resource) or is_nil(p_resource)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_pointFactory = PointFactory.jm_getInstance()
        l_list = JR.call(this, :jm_getList, [])
        l_scale = JR.call(JR.call(JR.get(GameConfigurationCentral.jm_getInstance(), :SCALE), :jm_getValue, []), :jm_intValue, [])
        l_size = JR.call(JR.call(this, :jm_getList, []), :jm_size, [])
        (jloop_n69377 = fn jloop_n69377, l_index ->
          if (l_index < l_size) do
            l_featureInterface = JR.aget(JR.get(l_list, :objectArray), l_index)
            if JR.call(l_featureInterface, :jm_isFeature, []) do
                l_rectangle = JR.call(l_featureInterface, :jm_getRectangle, [p_resource])
                if (l_rectangle != RectangleFactory.jstatic_SINGLETON()) do
                    throw({:jreturn, GameRectangle.jnew(JR.call(l_pointFactory, :jm_createXY, [p_x, p_y]), (Bitwise.bsr((JR.int32(JR.call(l_rectangle, :jm_getWidth, []) * l_scale)), 1)), (Bitwise.bsr((JR.int32(JR.call(l_rectangle, :jm_getHeight, []) * l_scale)), 1)))})
                end
            end
            jloop_n69377.(jloop_n69377, JR.int32(l_index + 1))
          end
        end
        jloop_n69377.(jloop_n69377, 0))
        throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["No rectangle available for current feature selection or Resource: "]), :jm_append, [p_resource]), :jm_toString, []))})
    end)
  end

  def jm_getRectangleXY(this, a1, a2, a3), do: JR.scall(FeaturedResourceFactory, :jm_getRectangleXY, [this, a1, a2, a3])


  def jm_getProcedural(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    _ = this
    __MODULE__.jm_getBasicAnimationInterfaceFactoryInstance(this, p_resource)
  end

  def jm_getProcedural(this, a1), do: JR.scall(FeaturedResourceFactory, :jm_getProcedural, [this, a1])


  def jm_get(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    _ = this
    __MODULE__.jm_getBasicAnimationInterfaceFactoryInstance(this, p_resource)
  end

  def jm_get(this, a1), do: JR.scall(FeaturedResourceFactory, :jm_get, [this, a1])


  def jm_getBasicAnimationInterfaceFactoryInstance(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_list = JR.call(this, :jm_getList, [])
        l_resourceTypeAvailableList = BasicArrayListD.jnew()
        l_size = JR.call(JR.call(this, :jm_getList, []), :jm_size, [])
        JR.lset(f, :featureInterface, nil)
        JR.lset(f, :animationInterfaceFactoryInterface, nil)
        (jloop_n70372 = fn jloop_n70372, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :featureInterface, JR.aget(JR.get(l_list, :objectArray), l_index))
            if JR.call(JR.lget(f, :featureInterface), :jm_isFeature, []) do
                JR.call(l_resourceTypeAvailableList, :jm_add, [JR.lget(f, :featureInterface)])
                JR.lset(f, :animationInterfaceFactoryInterface, JR.call(JR.lget(f, :featureInterface), :jm_getBasicAnimationInterfaceFactoryInstance, [p_resource]))
                if (JR.lget(f, :animationInterfaceFactoryInterface) != NullAnimationFactory.jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY()) do
                    throw({:jreturn, JR.lget(f, :animationInterfaceFactoryInterface)})
                end
            end
            jloop_n70372.(jloop_n70372, JR.int32(l_index + 1))
          end
        end
        jloop_n70372.(jloop_n70372, 0))
        if (JR.call(l_resourceTypeAvailableList, :jm_size, []) > 0) do
            l_NO_ANIMATION_AVAILABLE_FROM = "No animation available from: "
            l_FOR_FACTORIES = " factories: "
            l_FOR_RESOURCE = " for Resource: "
            l_HAS_KEY = " has: "
            l_RESOURCES_LABEL = " resources "
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_NO_ANIMATION_AVAILABLE_FROM])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(l_resourceTypeAvailableList, :jm_size, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :FORWARD_SLASH)])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [l_size])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_FOR_FACTORIES])
            l_size2 = JR.call(l_resourceTypeAvailableList, :jm_size, [])
            (jloop_n71617 = fn jloop_n71617, l_index ->
              if (l_index < l_size2) do
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.call(l_resourceTypeAvailableList, :jm_get, [l_index]), :jm_toString, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)])
                jloop_n71617.(jloop_n71617, JR.int32(l_index + 1))
              end
            end
            jloop_n71617.(jloop_n71617, 0))
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_FOR_RESOURCE])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_resource])
            (jloop_n71858 = fn jloop_n71858, l_index ->
              if (l_index < l_size) do
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
                JR.lset(f, :featureInterface, JR.aget(JR.get(l_list, :objectArray), l_index))
                if JR.call(JR.lget(f, :featureInterface), :jm_isFeature, []) do
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :featureInterface)])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_HAS_KEY])
                    JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(JR.call(JR.lget(f, :featureInterface), :jm_getHashtable, []), :jm_size, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_RESOURCES_LABEL])
                end
                jloop_n71858.(jloop_n71858, JR.int32(l_index + 1))
              end
            end
            jloop_n71858.(jloop_n71858, 0))
            throw({:jexception, JR.exception("Exception", JR.call(JR.lget(f, :stringBuffer), :jm_toString, []))})
        else
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            (jloop_n70736 = fn jloop_n70736, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :featureInterface, JR.aget(JR.get(l_list, :objectArray), l_index))
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :featureInterface), :jm_toString, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
                jloop_n70736.(jloop_n70736, JR.int32(l_index + 1))
              end
            end
            jloop_n70736.(jloop_n70736, 0))
            l_result = JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])
            JR.call(JR.lget(f, :stringBuffer), :jm_delete, [0, JR.call(JR.lget(f, :stringBuffer), :jm_length, [])])
            throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(JR.call(JR.call(JR.lget(f, :stringBuffer), :jm_append, ["No feature resource type available for Resource: "]), :jm_append, [p_resource]), :jm_append, [" Resource Factories Available: "]), :jm_append, [l_result]), :jm_toString, []))})
        end
    end)
  end

  def jm_getBasicAnimationInterfaceFactoryInstance(this, a1), do: JR.scall(FeaturedResourceFactory, :jm_getBasicAnimationInterfaceFactoryInstance, [this, a1])
end


