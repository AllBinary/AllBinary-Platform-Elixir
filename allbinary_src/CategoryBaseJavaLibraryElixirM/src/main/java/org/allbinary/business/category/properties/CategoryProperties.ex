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
# package org.allbinary.business.category.properties

defmodule CategoryProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CategoryPropertiesInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getPath), do: CategoryHierarchyInterface
  def jparam_type(:jm_setValue), do: String
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil

def jstatic_MAXDEPTH(), do: 100
  def jstatic_set_MAXDEPTH(value), do: JR.static_put(__MODULE__, :MAXDEPTH, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :category, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :category, p_name)
    end)
  end

  def jinit(this, p_node) do
    cond do
      JR.instance_of(p_node, Node) -> jctor_N72568(this, p_node)
      true -> jctor_N72657(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N72498, [String]}, {:jctor_N72568, [Node]}, {:jctor_N72657, [J.HashMap]}]


  def jctor_N72498(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :category, p_name)
    end)
  end

  def jctor_N72568(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :category, CategoryUtil.jm_getNameFromNode(p_node))
    end)
  end

  def jctor_N72657(this, p_categoryPropertiesHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :category, JR.new_string(JR.call(p_categoryPropertiesHashMap, :jm_get, [JR.get(CategoryData.jm_getInstance(), :NAME)])))
    end)
  end




  def jm_isRealRoot(this) do
    _ = this
    false
  end


  def jm_isRoot(this) do
    _ = this
    false
  end


  def jm_getKey(this) do
    _ = this
    JR.call(this, :jm_getValue, [])
  end


  def jm_getValue(this) do
    _ = this
    JR.get(this, :category)
  end


  def jm_getPath(this, p_categoryHierarchyInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_abPathData = AbPathData.jm_getInstance()
        l_pathStringBuffer = StringMaker.jnew()
        l_list = BasicArrayListD.jnew()
        JR.lset(f, :nextParentCategoryInterface, JR.call(p_categoryHierarchyInterface, :jm_getParent, []))
        if (this != JR.call(JR.lget(f, :nextParentCategoryInterface), :jm_getProperties, [])) do
            JR.lset(f, :depthIndex, 0)
            JR.jwhile(fn -> (JR.lget(f, :nextParentCategoryInterface) != nil) end, fn ->
                if JR.call(JR.call(JR.lget(f, :nextParentCategoryInterface), :jm_getProperties, []), :jm_isRealRoot, []) do
                    throw(:jbreak)
                end
                if JR.call(JR.call(JR.lget(f, :nextParentCategoryInterface), :jm_getProperties, []), :jm_isRoot, []) do
                    JR.call(l_list, :jm_addAt, [0, JR.call(JR.call(JR.lget(f, :nextParentCategoryInterface), :jm_getPath, []), :jm_toString, [])])
                else
                    JR.call(l_pathStringBuffer, :jm_delete, [0, JR.call(l_pathStringBuffer, :jm_length, [])])
                    JR.call(l_list, :jm_addAt, [0, JR.call(JR.call(JR.call(l_pathStringBuffer, :jm_append, [JR.get(l_abPathData, :SEPARATOR)]), :jm_append, [JR.call(JR.call(JR.lget(f, :nextParentCategoryInterface), :jm_getProperties, []), :jm_getValue, [])]), :jm_toString, [])])
                end
                if (JR.lget(f, :nextParentCategoryInterface) == JR.call(JR.call(JR.lget(f, :nextParentCategoryInterface), :jm_getHierarchy, []), :jm_getParent, [])) do
                    throw(:jbreak)
                end
                JR.lset(f, :nextParentCategoryInterface, JR.call(JR.call(JR.lget(f, :nextParentCategoryInterface), :jm_getHierarchy, []), :jm_getParent, []))
                JR.lpostinc(f, :depthIndex, 1, :int32)
                if (JR.lget(f, :depthIndex) > CategoryProperties.jstatic_MAXDEPTH()) do
                    throw({:jexception, JR.exception("Exception", "Probably Major Error")})
                end
            end)
        end
        JR.call(l_pathStringBuffer, :jm_delete, [0, JR.call(l_pathStringBuffer, :jm_length, [])])
        JR.call(JR.call(l_pathStringBuffer, :jm_append, [JR.get(l_abPathData, :SEPARATOR)]), :jm_append, [JR.call(this, :jm_getValue, [])])
        l_size = JR.call(l_list, :jm_size, [])
        (jloop_n73862 = fn jloop_n73862, l_index ->
          if (l_index < l_size) do
            JR.call(l_pathStringBuffer, :jm_append, [JR.call(l_list, :jm_get, [l_index])])
            jloop_n73862.(jloop_n73862, JR.int32(l_index + 1))
          end
        end
        jloop_n73862.(jloop_n73862, 0))
        JR.call(l_pathStringBuffer, :jm_append, [JR.get(l_abPathData, :SEPARATOR)])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["path = " <> JR.str(JR.call(l_pathStringBuffer, :jm_toString, [])), this, "getPath"])
        end
        throw({:jreturn, AbPath.jnew(JR.call(l_pathStringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))})
    end)
  end


  def jm_getFileName(this) do
    _ = this
    JR.str(JR.call(this, :jm_getValue, [])) <> JR.str(JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)) <> JR.str(JR.get(CategoryData.jm_getInstance(), :UNCRYPTED_EXTENSION))
  end


  def jm_getWebAppPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", "Not Root")})
    end)
  end


  def jm_setValue(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :category, p_value)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :returnBoolean, false)
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [JR.get(this, :category), 1, AbSqlData.jstatic_MAXSTRING()]) do
            JR.lset(f, :returnBoolean, true)
        end
        throw({:jreturn, JR.lget(f, :returnBoolean)})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_categoryHashMap, :jm_put, [JR.get(CategoryData.jm_getInstance(), :NAME), JR.get(this, :category)])
        throw({:jreturn, l_categoryHashMap})
    end)
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryVector = BasicArrayListD.jnew()
        JR.call(l_categoryVector, :jm_add, [JR.get(this, :category)])
        throw({:jreturn, l_categoryVector})
    end)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_validationInfo(this) do
    _ = this
    nil
  end
end


