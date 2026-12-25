# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.util

defmodule ABVector do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.Vector
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_contains), do: JObject
  def jparam_type(:jm_indexOf), do: JObject
  def jparam_type(:jm_lastIndexOf), do: JObject
  def jparam_type(:jm_addElement), do: E
  def jparam_type(:jm_removeElement), do: JObject
  def jparam_type(:jm_add), do: E
  def jparam_type(:jm_equals), do: JObject
  def jparam_type(_), do: nil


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
    J.Vector.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_ensureCapacity(this, p_minCapacity) when is_integer(p_minCapacity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.Vector, :jm_ensureCapacity, [this, p_minCapacity])
    end)
  end

  def jm_ensureCapacity(this, a1), do: JR.scall(J.Vector, :jm_ensureCapacity, [this, a1])


  def jm_capacity(this) do
    _ = this
    JR.scall(J.Vector, :jm_capacity, [this])
  end


  def jm_size(this) do
    _ = this
    JR.scall(J.Vector, :jm_size, [this])
  end


  def jm_isEmpty(this) do
    _ = this
    JR.scall(J.Vector, :jm_isEmpty, [this])
  end


  def jm_contains(this, p_obj) do
    _ = this
    JR.scall(J.Vector, :jm_contains, [this, p_obj])
  end


  def jm_indexOf(this, p_obj) do
    _ = this
    JR.scall(J.Vector, :jm_indexOf, [this, p_obj])
  end


  def jm_lastIndexOf(this, p_obj) do
    _ = this
    JR.scall(J.Vector, :jm_lastIndexOf, [this, p_obj])
  end


  def jm_elementAt(this, p_index) when is_integer(p_index) do
    _ = this
    JR.scall(J.Vector, :jm_elementAt, [this, p_index])
  end

  def jm_elementAt(this, a1), do: JR.scall(J.Vector, :jm_elementAt, [this, a1])


  def jm_firstElement(this) do
    _ = this
    JR.scall(J.Vector, :jm_firstElement, [this])
  end


  def jm_lastElement(this) do
    _ = this
    JR.scall(J.Vector, :jm_lastElement, [this])
  end


  def jm_setElementAt(this, p_obj, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.Vector, :jm_setElementAt, [this, p_obj, p_index])
    end)
  end

  def jm_setElementAt(this, a1, a2), do: JR.scall(J.Vector, :jm_setElementAt, [this, a1, a2])


  def jm_removeElementAt(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.Vector, :jm_removeElementAt, [this, p_index])
    end)
  end

  def jm_removeElementAt(this, a1), do: JR.scall(J.Vector, :jm_removeElementAt, [this, a1])


  def jm_addElement(this, p_obj) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.Vector, :jm_addElement, [this, p_obj])
    end)
  end


  def jm_insertElementAt(this, p_obj, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.Vector, :jm_insertElementAt, [this, p_obj, p_index])
    end)
  end

  def jm_insertElementAt(this, a1, a2), do: JR.scall(J.Vector, :jm_insertElementAt, [this, a1, a2])


  def jm_removeElement(this, p_obj) do
    _ = this
    JR.scall(J.Vector, :jm_removeElement, [this, p_obj])
  end


  def jm_removeAllElements(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.Vector, :jm_removeAllElements, [this])
    end)
  end


  def jm_clone(this) do
    _ = this
    JR.scall(J.Vector, :jm_clone, [this])
  end


  def jm_toArray(this) do
    _ = this
    JR.scall(J.Vector, :jm_toArray, [this])
  end


  def jm_set(this, p_index, p_element) when is_integer(p_index) do
    _ = this
    JR.scall(J.Vector, :jm_set, [this, p_index, p_element])
  end

  def jm_set(this, a1, a2), do: JR.scall(J.Vector, :jm_set, [this, a1, a2])


  def jm_add(this, p_element) do
    _ = this
    JR.scall(J.Vector, :jm_add, [this, p_element])
  end


  def jm_remove(this, p_index) when is_integer(p_index) do
    _ = this
    JR.scall(J.Vector, :jm_remove, [this, p_index])
  end

  def jm_remove(this, p_obj) do
    _ = this
    JR.scall(J.Vector, :jm_remove, [this, p_obj])
  end


  def jm_add(this, p_index, p_element) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.Vector, :jm_add, [this, p_index, p_element])
    end)
  end

  def jm_add(this, a1, a2), do: JR.scall(J.Vector, :jm_add, [this, a1, a2])



  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.Vector, :jm_clear, [this])
    end)
  end


  def jm_equals(this, p_obj) do
    _ = this
    JR.scall(J.Vector, :jm_equals, [this, p_obj])
  end


  def jm_hashCode(this) do
    _ = this
    JR.scall(J.Vector, :jm_hashCode, [this])
  end


  def jm_toString(this) do
    _ = this
    JR.scall(J.Vector, :jm_toString, [this])
  end


  def jm_removeRange(this, p_fromIndex, p_toIndex) when is_integer(p_fromIndex) and is_integer(p_toIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.Vector, :jm_removeRange, [this, p_fromIndex, p_toIndex])
    end)
  end

  def jm_removeRange(this, a1, a2), do: JR.scall(J.Vector, :jm_removeRange, [this, a1, a2])
end


