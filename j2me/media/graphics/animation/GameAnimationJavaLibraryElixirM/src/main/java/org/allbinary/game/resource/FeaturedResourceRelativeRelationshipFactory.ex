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
# package org.allbinary.game.resource

defmodule FeaturedResourceRelativeRelationshipFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: FeaturedResourceFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_INSTANCE(), do: JR.static_get(__MODULE__, :INSTANCE, fn -> nil end)
  def jstatic_set_INSTANCE(value), do: JR.static_put(__MODULE__, :INSTANCE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :INSTANCE, fn -> jstatic_set_INSTANCE(FeaturedResourceRelativeRelationshipFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :basicArrayListUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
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
    FeaturedResourceRelativeRelationshipFactory.jstatic_INSTANCE()
  end


  def jm_getRelativeRelationshipList(this, p_resource, p_layer) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_featureReleaseList = JR.call(this, :jm_getList, [])
        l_size = JR.call(JR.call(this, :jm_getList, []), :jm_size, [])
        (jloop_n69958 = fn jloop_n69958, l_index ->
          if (l_index < l_size) do
            l_featureInterface = JR.aget(JR.get(l_featureReleaseList, :objectArray), l_index)
            if JR.call(l_featureInterface, :jm_isFeature, []) do
                l_list = JR.call(l_featureInterface, :jm_getResourceRelativeRelationshipList, [p_resource])
                if (l_list != JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])) do
                    throw({:jreturn, __MODULE__.jm_duplicate(this, l_list, p_layer)})
                end
            end
            jloop_n69958.(jloop_n69958, JR.int32(l_index + 1))
          end
        end
        jloop_n69958.(jloop_n69958, 0))
        throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Not available for current feature selection or Resource: "]), :jm_append, [p_resource]), :jm_toString, []))})
    end)
  end

  def jm_getRelativeRelationshipList(this, a1, a2), do: JR.scall(FeaturedResourceFactory, :jm_getRelativeRelationshipList, [this, a1, a2])


  def jm_duplicate(this, p_list, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_pointFactory = PointFactory.jm_getInstance()
        l_newList = BasicArrayListD.jnew()
        l_size = JR.call(p_list, :jm_size, [])
        (jloop_n70550 = fn jloop_n70550, l_index ->
          if (l_index < l_size) do
            l_relativeRelationship = JR.aget(JR.get(p_list, :objectArray), l_index)
            JR.call(l_newList, :jm_add, [RelativeLayerRelationship.jnew(p_layer, JR.call(l_pointFactory, :jm_createXY, [JR.call(l_relativeRelationship, :jm_getX, []), JR.call(l_relativeRelationship, :jm_getY, [])]), JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))])
            jloop_n70550.(jloop_n70550, JR.int32(l_index + 1))
          end
        end
        jloop_n70550.(jloop_n70550, 0))
        throw({:jreturn, l_newList})
    end)
  end
end


