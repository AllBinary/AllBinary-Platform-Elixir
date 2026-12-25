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

defmodule PointsDomUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PointsDomUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :LINES, nil)
    JR.put(this, :POINTONE, nil)
    JR.put(this, :POINTTWO, nil)
    JR.put(this, :ROTATEDPOINTONE, nil)
    JR.put(this, :ROTATEDPOINTTWO, nil)
    JR.put(this, :LINE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :LINES, "lines")
        JR.rput(this, :POINTONE, "pointOne")
        JR.rput(this, :POINTTWO, "pointTwo")
        JR.rput(this, :ROTATEDPOINTONE, "rotatedPointOne")
        JR.rput(this, :ROTATEDPOINTTWO, "rotatedPointTwo")
        JR.rput(this, :LINE, "line")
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
    PointsDomUtil.jstatic_instance()
  end


  def jm_toDom(this, p_canvasDom, p_pointVector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_tempPointVector = JR.call(PointsUtil.jm_getInstance(), :jm_doTransforms, [p_pointVector, JR.call(p_canvasDom, :jm_getAngle, []), JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.call(JR.call(p_canvasDom, :jm_getDimension, []), :jm_getWidth, []), JR.call(JR.call(p_canvasDom, :jm_getDimension, []), :jm_getHeight, [])])])
        l_document = WorkAreaJPanel.jm_getDocument()
        l_linesNode = JR.call(l_document, :jm_createElement, [JR.get(this, :LINES)])
        l_size2 = JR.call(l_tempPointVector, :jm_size, [])
        l_size = JR.call(p_pointVector, :jm_size, [])
        JR.lset(f, :firstPoint, nil)
        JR.lset(f, :rotatedFirstPoint, nil)
        JR.lset(f, :index, 0)
        if ((JR.lget(f, :index) < l_size) && (JR.lget(f, :index) < l_size2)) do
            JR.lset(f, :rotatedFirstPoint, JR.call(l_tempPointVector, :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :firstPoint, JR.call(p_pointVector, :jm_get, [JR.lget(f, :index)]))
            JR.lpostinc(f, :index, 1, :int32)
        end
        JR.jwhile(fn -> ((JR.lget(f, :index) < l_size) && (JR.lget(f, :index) < l_size2)) end, fn ->
            l_lineNode = JR.call(l_document, :jm_createElement, [JR.get(this, :LINE)])
            l_rotatedSecondPoint = JR.call(l_tempPointVector, :jm_get, [JR.lget(f, :index)])
            l_secondPoint = JR.call(p_pointVector, :jm_get, [JR.lget(f, :index)])
            l_pointOneNode = __MODULE__.jm_getPointNode(this, JR.lget(f, :firstPoint), JR.get(this, :POINTONE))
            l_pointTwoNode = __MODULE__.jm_getPointNode(this, l_secondPoint, JR.get(this, :POINTTWO))
            l_rotatedPointOneNode = __MODULE__.jm_getPointNode(this, JR.lget(f, :rotatedFirstPoint), JR.get(this, :ROTATEDPOINTONE))
            l_rotatedPointTwoNode = __MODULE__.jm_getPointNode(this, l_rotatedSecondPoint, JR.get(this, :ROTATEDPOINTTWO))
            JR.call(l_lineNode, :jm_appendChild, [l_pointOneNode])
            JR.call(l_lineNode, :jm_appendChild, [l_pointTwoNode])
            JR.call(l_lineNode, :jm_appendChild, [l_rotatedPointOneNode])
            JR.call(l_lineNode, :jm_appendChild, [l_rotatedPointTwoNode])
            JR.lset(f, :firstPoint, l_secondPoint)
            JR.lset(f, :rotatedFirstPoint, l_rotatedSecondPoint)
            JR.call(l_linesNode, :jm_appendChild, [l_lineNode])
            JR.lpostinc(f, :index, 1, :int32)
        end)
        throw({:jreturn, l_linesNode})
    end)
  end


  def jm_getPointNode(this, p_point, p_pointName) when (is_binary(p_pointName) or is_nil(p_pointName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_document = WorkAreaJPanel.jm_getDocument()
        l_pointNode = JR.call(l_document, :jm_createElement, [p_pointName])
        l_xNode = JR.call(l_document, :jm_createElement, [JR.get(PositionStrings.jm_getInstance(), :X)])
        l_xTextNode = JR.call(l_document, :jm_createTextNode, [JR.str(JR.call(p_point, :jm_getX, []))])
        JR.call(l_xNode, :jm_appendChild, [l_xTextNode])
        l_yNode = JR.call(l_document, :jm_createElement, [JR.get(PositionStrings.jm_getInstance(), :Y)])
        l_yTextNode = JR.call(l_document, :jm_createTextNode, [JR.str(JR.call(p_point, :jm_getY, []))])
        JR.call(l_yNode, :jm_appendChild, [l_yTextNode])
        JR.call(l_pointNode, :jm_appendChild, [l_xNode])
        JR.call(l_pointNode, :jm_appendChild, [l_yNode])
        throw({:jreturn, l_pointNode})
    end)
  end
end


