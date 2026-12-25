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
# package org.allbinary.business.category

defmodule Category do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CategoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addChildProperty), do: CategoryPropertiesInterface
  def jparam_type(:jm_addChild), do: CategoryInterface
  def jparam_type(:jm_removeChild), do: CategoryInterface
  def jparam_type(:jm_removal), do: BasicArrayList
  def jparam_type(:jm_removeDuplicateChild), do: CategoryInterface
  def jparam_type(:jm_setProperties), do: CategoryPropertiesInterface
  def jparam_type(:jm_setHierarchy), do: CategoryHierarchyInterface
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil

def jstatic_NOT_ROOT(), do: "This is not the root so it has no file path."
  def jstatic_set_NOT_ROOT(value), do: JR.static_put(__MODULE__, :NOT_ROOT, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :categoryHierarchyInterface, nil)
    JR.put(this, :categoryPropertiesInterface, nil)
    JR.put(this, :childCategoryVector, nil)
    JR.put(this, :typeVector, nil)
    JR.put(this, :PROPERTIES, nil)
    JR.put(this, :CATEGORY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        JR.rput(this, :childCategoryVector, BasicArrayListD.jnew())
        JR.rput(this, :typeVector, BasicArrayListD.jnew())
        JR.rput(this, :PROPERTIES, 1)
        JR.rput(this, :CATEGORY, 0)
    nil
  end


  def jnew(p_categoryPropertiesFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_categoryPropertiesFactoryInterface)
    this
  end

  def jinit(this, p_categoryPropertiesFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, "Category(CategoryPropertiesFactoryInterface)"])
        end
        JR.rput(this, :categoryPropertiesInterface, JR.call(p_categoryPropertiesFactoryInterface, :jm_getInstance, []))
        JR.rput(this, :categoryHierarchyInterface, CategoryHierarchy.jnew(this, this))
        JR.call(this, :jm_log, [])
    end)
  end


  def jnew(p_categoryPropertiesFactoryInterface, p_level) when is_integer(p_level) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_categoryPropertiesFactoryInterface, p_level)
    this
  end

  def jinit(this, p_categoryPropertiesFactoryInterface, p_level) when is_integer(p_level) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :categoryPropertiesInterface, JR.call(p_categoryPropertiesFactoryInterface, :jm_getInstance, []))
        JR.rput(this, :categoryHierarchyInterface, CategoryHierarchy.jnew(this, this, p_level))
        JR.call(this, :jm_log, [])
    end)
  end


  def jnew(p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface)
    this
  end

  def jinit(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :categoryPropertiesInterface, JR.call(p_categoryPropertiesFactoryInterface, :jm_getInstance, []))
        JR.rput(this, :categoryHierarchyInterface, CategoryHierarchy.jnew(p_rootCategoryInterface, p_parentCategoryInterface))
        JR.call(this, :jm_log, [])
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.call(JR.get(this, :categoryPropertiesInterface), :jm_getKey, [])
  end


  def jm_getRootFilePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :rootAbPath, AbPath.jnew(Category.jstatic_NOT_ROOT(), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        l_categoryInterface = JR.call(JR.get(this, :categoryHierarchyInterface), :jm_getRoot, [])
        if JR.call(JR.call(l_categoryInterface, :jm_getProperties, []), :jm_isRoot, []) do
            l_rootCategoryPropertiesInterface = JR.call(l_categoryInterface, :jm_getProperties, [])
            JR.lset(f, :rootAbPath, JR.call(l_rootCategoryPropertiesInterface, :jm_getRootFilePath, []))
        end
        throw({:jreturn, JR.lget(f, :rootAbPath)})
    end)
  end


  def jm_getFilePath(this) do
    _ = this
    AbPath.jnew(JR.str(JR.call(JR.call(this, :jm_getRootFilePath, []), :jm_toString, [])) <> JR.str(JR.call(JR.call(JR.call(this, :jm_getProperties, []), :jm_getPath, [JR.call(this, :jm_getHierarchy, [])]), :jm_toString, [])), JR.call(JR.call(this, :jm_getProperties, []), :jm_getFileName, []))
  end


  def jm_getWebAppPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryInterface = JR.call(JR.get(this, :categoryHierarchyInterface), :jm_getRoot, [])
        throw({:jreturn, JR.call(JR.call(l_categoryInterface, :jm_getProperties, []), :jm_getWebAppPath, [])})
    end)
  end


  def jm_getPath(this) do
    _ = this
    JR.call(JR.get(this, :categoryPropertiesInterface), :jm_getPath, [JR.get(this, :categoryHierarchyInterface)])
  end


  def jm_addChildProperty(this, p_categoryPropertiesInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :typeVector), :jm_add, [JR.get(this, :PROPERTIES)])
        throw({:jreturn, JR.call(JR.get(this, :childCategoryVector), :jm_add, [p_categoryPropertiesInterface])})
    end)
  end


  def jm_addChild(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_removeDuplicateChild(this, p_categoryInterface)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["adding", this, "addChild"])
        end
        l_childCategoryHierarchyInterface = JR.call(p_categoryInterface, :jm_getHierarchy, [])
        JR.call(l_childCategoryHierarchyInterface, :jm_setParent, [this])
        JR.call(l_childCategoryHierarchyInterface, :jm_setRoot, [JR.call(JR.call(this, :jm_getHierarchy, []), :jm_getRoot, [])])
        JR.call(p_categoryInterface, :jm_setHierarchy, [l_childCategoryHierarchyInterface])
        JR.call(JR.get(this, :typeVector), :jm_add, [JR.get(this, :CATEGORY)])
        throw({:jreturn, JR.call(JR.get(this, :childCategoryVector), :jm_add, [p_categoryInterface])})
    end)
  end


  def jm_getChildNodes(this) do
    _ = this
    JR.get(this, :childCategoryVector)
  end


  def jm_removeChild(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_removalVector = BasicArrayListD.jnew()
        JR.lset(f, :bool_return, false)
        l_size = JR.call(JR.get(this, :childCategoryVector), :jm_size, [])
        (jloop_n75229 = fn jloop_n75229, l_index ->
          if (l_index < l_size) do
            if (JR.get(this, :CATEGORY) == JR.call(JR.get(this, :typeVector), :jm_get, [l_index])) do
                l_anyType = JR.call(JR.get(this, :childCategoryVector), :jm_get, [l_index])
                l_currentCategoryInterface = l_anyType
                if (JR.call(JR.call(JR.call(l_currentCategoryInterface, :jm_getProperties, []), :jm_getValue, []), :jm_compareTo, [JR.call(JR.call(p_categoryInterface, :jm_getProperties, []), :jm_getValue, [])]) == 0) do
                    JR.call(l_removalVector, :jm_add, [l_currentCategoryInterface])
                    JR.lset(f, :bool_return, true)
                end
            end
            jloop_n75229.(jloop_n75229, JR.int32(l_index + 1))
          end
        end
        jloop_n75229.(jloop_n75229, 0))
        __MODULE__.jm_removal(this, l_removalVector)
        throw({:jreturn, JR.lget(f, :bool_return)})
    end)
  end


  def jm_removal(this, p_removalVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_removalSize = JR.call(p_removalVector, :jm_size, [])
        (jloop_n75733 = fn jloop_n75733, l_index ->
          if (l_index < l_removalSize) do
            l_anyType = JR.call(p_removalVector, :jm_get, [l_index])
            l_objectIndex = JR.call(JR.get(this, :childCategoryVector), :jm_indexOf, [l_anyType])
            JR.call(JR.get(this, :typeVector), :jm_remove, [l_objectIndex])
            JR.call(JR.get(this, :childCategoryVector), :jm_remove, [l_objectIndex])
            jloop_n75733.(jloop_n75733, JR.int32(l_index + 1))
          end
        end
        jloop_n75733.(jloop_n75733, 0))
    end)
  end


  def jm_removeDuplicateChild(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_removalVector = BasicArrayListD.jnew()
        JR.lset(f, :bool_return, false)
        l_size = JR.call(JR.get(this, :childCategoryVector), :jm_size, [])
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_anyType = JR.call(JR.get(this, :childCategoryVector), :jm_get, [JR.lget(f, :index)])
            if (JR.get(this, :PROPERTIES) == JR.call(JR.get(this, :typeVector), :jm_get, [JR.lget(f, :index)])) do
                JR.lset(f, :categoryPropertiesInterface, l_anyType)
                if (JR.call(JR.call(JR.call(p_categoryInterface, :jm_getProperties, []), :jm_getValue, []), :jm_compareTo, [JR.call(JR.lget(f, :categoryPropertiesInterface), :jm_getValue, [])]) == 0) do
                    JR.call(l_removalVector, :jm_add, [JR.lget(f, :categoryPropertiesInterface)])
                    JR.lset(f, :bool_return, true)
                    throw(:jbreak)
                end
            else
                if (JR.get(this, :CATEGORY) == JR.call(JR.get(this, :typeVector), :jm_get, [JR.lget(f, :index)])) do
                l_existingCategoryInterface = l_anyType
                JR.lset(f, :categoryPropertiesInterface, JR.call(l_existingCategoryInterface, :jm_getProperties, []))
                if (JR.call(JR.call(JR.call(p_categoryInterface, :jm_getProperties, []), :jm_getValue, []), :jm_compareTo, [JR.call(JR.lget(f, :categoryPropertiesInterface), :jm_getValue, [])]) == 0) do
                    JR.call(l_removalVector, :jm_add, [l_existingCategoryInterface])
                    JR.lset(f, :bool_return, true)
                    throw(:jbreak)
                end
            end
            end
        end)
        __MODULE__.jm_removal(this, l_removalVector)
        throw({:jreturn, JR.lget(f, :bool_return)})
    end)
  end


  def jm_isLeaf(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :childCategoryVector) == nil) do
            throw({:jexception, JR.exception("Exception", "Category Error")})
        end
        if (JR.call(JR.get(this, :childCategoryVector), :jm_size, []) == 0) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getProperties(this) do
    _ = this
    JR.get(this, :categoryPropertiesInterface)
  end


  def jm_setProperties(this, p_categoryPropertiesInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :categoryPropertiesInterface, p_categoryPropertiesInterface)
    end)
  end


  def jm_getHierarchy(this) do
    _ = this
    JR.get(this, :categoryHierarchyInterface)
  end


  def jm_setHierarchy(this, p_categoryHierarchyInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :categoryHierarchyInterface, p_categoryHierarchyInterface)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.call(JR.get(this, :categoryPropertiesInterface), :jm_isValid, []), :jm_booleanValue, []) do
            throw({:jreturn, false})
        end
        l_size = JR.call(JR.get(this, :childCategoryVector), :jm_size, [])
        (jloop_n77375 = fn jloop_n77375, l_index ->
          if (l_index < l_size) do
            l_anyType = JR.call(JR.get(this, :childCategoryVector), :jm_get, [l_index])
            if (JR.get(this, :PROPERTIES) == JR.call(JR.get(this, :typeVector), :jm_get, [l_index])) do
                l_categoryPropertiesInterface = l_anyType
                if !JR.call(JR.call(l_categoryPropertiesInterface, :jm_isValid, []), :jm_booleanValue, []) do
                    throw({:jreturn, false})
                end
            else
                if (JR.get(this, :CATEGORY) == JR.call(JR.get(this, :typeVector), :jm_get, [l_index])) do
                l_categoryInterface = l_anyType
                if !JR.call(JR.call(l_categoryInterface, :jm_isValid, []), :jm_booleanValue, []) do
                    throw({:jreturn, false})
                end
            end
            end
            jloop_n77375.(jloop_n77375, JR.int32(l_index + 1))
          end
        end
        jloop_n77375.(jloop_n77375, 0))
        throw({:jreturn, true})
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


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryHashMap = JR.call(JR.get(this, :categoryPropertiesInterface), :jm_toHashMap, [])
        throw({:jreturn, l_categoryHashMap})
    end)
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryVector = JR.call(JR.get(this, :categoryPropertiesInterface), :jm_toVector, [])
        JR.call(l_categoryVector, :jm_add, [JR.get(this, :childCategoryVector)])
        throw({:jreturn, l_categoryVector})
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Category Name: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :categoryPropertiesInterface), :jm_getValue, [])])
            JR.call(l_stringBuffer, :jm_append, ["\nPath = "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getPath, []), :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, ["\nFile Path: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getFilePath, []), :jm_toString, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "log()"])
        end
    end)
  end
end


