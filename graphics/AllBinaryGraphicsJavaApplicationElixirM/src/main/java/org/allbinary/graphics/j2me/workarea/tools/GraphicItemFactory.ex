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
# package org.allbinary.graphics.j2me.workarea.tools

defmodule GraphicItemFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GraphicItemFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :graphicItems, nil)
    JR.put(this, :DEFAULT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :DEFAULT, SelectionToolFactory.jnew())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GraphicItemFactory.jstatic_instance()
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
        JR.rput(this, :graphicItems, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        JR.call(JR.get(this, :graphicItems), :jm_put, [LinesGraphicItem.jm_getStaticName(), LinesGraphicItemFactory.jnew()])
    end)
  end


  def jm_getInstance(this, p_itemName) when (is_binary(p_itemName) or is_nil(p_itemName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :graphicsItemInterfaceFactoryInterface, JR.call(JR.get(this, :graphicItems), :jm_get, [p_itemName]))
        if (JR.lget(f, :graphicsItemInterfaceFactoryInterface) == nil) do
            JR.lset(f, :graphicsItemInterfaceFactoryInterface, JR.get(this, :DEFAULT))
        end
        throw({:jreturn, JR.lget(f, :graphicsItemInterfaceFactoryInterface)})
    end)
  end

  def jm_getInstance(this, p_graphicItemNodeList) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_numberOfItems = JR.call(p_graphicItemNodeList, :jm_size, [])
        l_graphicItemHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        if LOGGING.jm_contains(LOGGING.jstatic_MENUEVENT()) do
            nil
        end
        (jloop_n71541 = fn jloop_n71541, l_index ->
          if (l_index < l_numberOfItems) do
            l_graphicItem = GraphicItemBuilder.jm_getInstance(JR.call(p_graphicItemNodeList, :jm_get, [l_index]))
            JR.call(l_graphicItemHashMap, :jm_put, [JR.call(l_graphicItem, :jm_getTreeNode, []), l_graphicItem])
            jloop_n71541.(jloop_n71541, JR.int32(l_index + 1))
          end
        end
        jloop_n71541.(jloop_n71541, 0))
        throw({:jreturn, l_graphicItemHashMap})
    end)
  end

end


