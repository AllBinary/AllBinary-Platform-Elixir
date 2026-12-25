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
# package org.allbinary.graphics.j2me.workarea

defmodule WorkAreaDom do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_WORKAREA(), do: "workArea"
  def jstatic_set_WORKAREA(value), do: JR.static_put(__MODULE__, :WORKAREA, value)
def jstatic_NAME(), do: "name"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_FRAMES(), do: "frames"
  def jstatic_set_FRAMES(value), do: JR.static_put(__MODULE__, :FRAMES, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :canvasNodeList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_document)
    this
  end

  def jinit(this, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_workAreaNodeList = JR.call(p_document, :jm_getElementsByTagName, [WorkAreaDom.jstatic_WORKAREA()])
        if (l_workAreaNodeList != nil) do
            l_numberOfworkAreas = JR.call(l_workAreaNodeList, :jm_getLength, [])
            if (l_numberOfworkAreas == 1) do
                l_numberOfNodes = JR.call(l_workAreaNodeList, :jm_getLength, [])
                l_nameNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [WorkAreaDom.jstatic_NAME(), JR.call(JR.call(l_workAreaNodeList, :jm_item, [0]), :jm_getChildNodes, [])])
                l_nameTextNode = JR.call(l_nameNode, :jm_getFirstChild, [])
                JR.rput(this, :name, JR.call(l_nameTextNode, :jm_getNodeValue, []))
            else
                throw({:jexception, JR.exception("Exception", "Wrong Number of WorkAreas: " <> JR.str(l_numberOfworkAreas))})
            end
            JR.rput(this, :canvasNodeList, JR.call(DomHelper.jm_getInstance(), :jm_getChildrenWithoutTextNodes, [WorkAreaDom.jstatic_FRAMES(), JR.call(JR.call(l_workAreaNodeList, :jm_item, [0]), :jm_getChildNodes, [])]))
        else
            throw({:jexception, JR.exception("Exception", "workArea Node Not Found")})
        end
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getCanvasNodes(this) do
    _ = this
    JR.get(this, :canvasNodeList)
  end
end


