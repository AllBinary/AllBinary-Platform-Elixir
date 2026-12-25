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
# package org.allbinary.game.layer.identification

defmodule GroupLayerManagerListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LayerManagerEventListener
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getGroupSizeFromInterface), do: GroupInterfaceCompositeInterface
  def jparam_type(:jm_getGroupSize), do: GameGroup
  def jparam_type(:jm_getList), do: GameGroup
  def jparam_type(:jm_areAllOtherGroupsEmpty), do: GameGroup
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onCreateLayerManagerEvent), do: LayerManagerEvent
  def jparam_type(:jm_onDeleteLayerManagerEvent), do: LayerManagerEvent
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(GroupLayerManagerListener.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :list, BasicArrayListD.jnew())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GroupLayerManagerListener.jstatic_SINGLETON()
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
      LayerManagerEventListener.jinit(this)
      jinitfields(this)
        JR.call(LayerManagerEventHandler.jm_getInstance(), :jm_addListener, [this])
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :groupList, nil)
        l_size = JR.call(JR.get(this, :list), :jm_size, [])
        (jloop_n71038 = fn jloop_n71038, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :groupList, JR.aget(JR.get(JR.get(this, :list), :objectArray), l_index))
            JR.call(JR.lget(f, :groupList), :jm_clear, [])
            jloop_n71038.(jloop_n71038, JR.int32(l_index - 1))
          end
        end
        jloop_n71038.(jloop_n71038, JR.int32(l_size - 1)))
    end)
  end


  def jm_getGroupSizeFromInterface(this, p_groupInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_groupInterfaceArray = JR.call(p_groupInterfaceCompositeInterface, :jm_getGroupInterface, [])
        throw({:jreturn, JR.call(this, :jm_getGroupSize, [JR.aget(l_groupInterfaceArray, 0)])})
    end)
  end


  def jm_getGroupSize(this, p_groupInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_id = JR.int32(JR.call(p_groupInterface, :jm_getGroupId, []))
        throw({:jreturn, __MODULE__.jm_getGroupSizeById(this, l_id)})
    end)
  end


  def jm_getList(this, p_groupInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_id = JR.int32(JR.call(p_groupInterface, :jm_getGroupId, []))
        throw({:jreturn, __MODULE__.jm_getListById(this, l_id)})
    end)
  end


  def jm_getListById(this, p_groupId) when is_integer(p_groupId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_groupList = JR.aget(JR.get(JR.get(this, :list), :objectArray), p_groupId)
        throw({:jreturn, l_groupList})
    end)
  end

  def jm_getListById(this, a1), do: JR.scall(LayerManagerEventListener, :jm_getListById, [this, a1])


  def jm_getGroupSizeById(this, p_groupId) when is_integer(p_groupId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_groupList = JR.aget(JR.get(JR.get(this, :list), :objectArray), p_groupId)
        l_size = JR.call(l_groupList, :jm_size, [])
        throw({:jreturn, l_size})
    end)
  end

  def jm_getGroupSizeById(this, a1), do: JR.scall(LayerManagerEventListener, :jm_getGroupSizeById, [this, a1])


  def jm_areAllOtherGroupsEmpty(this, p_groupInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_id = JR.int32(JR.call(p_groupInterface, :jm_getGroupId, []))
        l_size = JR.call(JR.get(this, :list), :jm_size, [])
        (jloop_n72074 = fn jloop_n72074, l_index ->
          if (l_index >= 0) do
            if (l_id != l_index) do
                l_groupSize = __MODULE__.jm_getGroupSizeById(this, l_index)
                if (l_groupSize != 0) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Group Size: "]), :jm_appendint, [l_groupSize]), :jm_toString, []), this, "areAllOtherGroupsEmpty"])
                    throw({:jreturn, false})
                end
            end
            jloop_n72074.(jloop_n72074, JR.int32(l_index - 1))
          end
        end
        jloop_n72074.(jloop_n72074, JR.int32(l_size - 1)))
        throw({:jreturn, true})
    end)
  end


  def jm_isIdInList(this, p_id, p_excludeGroupList) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.call(p_excludeGroupList, :jm_size, [])
        JR.lset(f, :groupInterfaceArray, nil)
        JR.lset(f, :groupInterface, nil)
        JR.lset(f, :groupId, 0)
        (jloop_n72549 = fn jloop_n72549, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :groupInterfaceArray, JR.aget(JR.get(p_excludeGroupList, :objectArray), l_index))
            l_size2 = JR.alength(JR.lget(f, :groupInterfaceArray))
            (jloop_n72666 = fn jloop_n72666, l_index2 ->
              if (l_index2 < l_size2) do
                JR.lset(f, :groupInterface, JR.aget(JR.lget(f, :groupInterfaceArray), l_index2))
                JR.lset(f, :groupId, JR.int32(JR.call(JR.lget(f, :groupInterface), :jm_getGroupId, [])))
                if (JR.lget(f, :groupId) == p_id) do
                    throw({:jreturn, true})
                end
                jloop_n72666.(jloop_n72666, JR.int32(l_index2 + 1))
              end
            end
            jloop_n72666.(jloop_n72666, 0))
            jloop_n72549.(jloop_n72549, JR.int32(l_index - 1))
          end
        end
        jloop_n72549.(jloop_n72549, JR.int32(l_size - 1)))
        throw({:jreturn, false})
    end)
  end

  def jm_isIdInList(this, a1, a2), do: JR.scall(LayerManagerEventListener, :jm_isIdInList, [this, a1, a2])


  def jm_areAllOtherGroupsLessThan(this, p_excludeGroupList, p_maxSize) when is_integer(p_maxSize) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :list), :jm_size, [])
        (jloop_n73067 = fn jloop_n73067, l_index ->
          if (l_index >= 0) do
            if !__MODULE__.jm_isIdInList(this, l_index, p_excludeGroupList) do
                l_groupSize = __MODULE__.jm_getGroupSizeById(this, l_index)
                if (l_groupSize >= p_maxSize) do
                    throw({:jreturn, false})
                end
            end
            jloop_n73067.(jloop_n73067, JR.int32(l_index - 1))
          end
        end
        jloop_n73067.(jloop_n73067, JR.int32(l_size - 1)))
        throw({:jreturn, true})
    end)
  end

  def jm_areAllOtherGroupsLessThan(this, a1, a2), do: JR.scall(LayerManagerEventListener, :jm_areAllOtherGroupsLessThan, [this, a1, a2])


  def jm_init(this, p_total) when is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.jwhile(fn -> (JR.call(JR.get(this, :list), :jm_size, []) <= JR.int32(p_total + 1)) end, fn ->
            JR.call(JR.get(this, :list), :jm_add, [BasicArrayListD.jnew()])
        end)
    end)
  end

  def jm_init(this, a1), do: JR.scall(LayerManagerEventListener, :jm_init, [this, a1])


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onCreateLayerManagerEvent(this, p_layerManagerEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_layerInterface = JR.call(p_layerManagerEvent, :jm_getLayerInterface, [])
        l_groupInterfaceArray = JR.call(l_layerInterface, :jm_getGroupInterface, [])
        l_size = JR.alength(l_groupInterfaceArray)
        JR.lset(f, :id, 0)
        JR.lset(f, :groupList, nil)
        (jloop_n73820 = fn jloop_n73820, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :id, JR.int32(JR.call(JR.aget(l_groupInterfaceArray, l_index), :jm_getGroupId, [])))
            JR.lset(f, :groupList, JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.lget(f, :id)))
            if (JR.lget(f, :groupList) == nil) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["id: "]), :jm_appendint, [JR.lget(f, :id)]), :jm_toString, []), this, "onCreateLayerManagerEvent"])
            end
            if !JR.call(JR.lget(f, :groupList), :jm_contains, [l_layerInterface]) do
                JR.call(JR.lget(f, :groupList), :jm_add, [l_layerInterface])
            else
                nil
            end
            jloop_n73820.(jloop_n73820, JR.int32(l_index + 1))
          end
        end
        jloop_n73820.(jloop_n73820, 0))
    end)
  end


  def jm_onDeleteLayerManagerEvent(this, p_layerManagerEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_layerInterface = JR.call(p_layerManagerEvent, :jm_getLayerInterface, [])
        l_groupInterfaceArray = JR.call(l_layerInterface, :jm_getGroupInterface, [])
        l_size = JR.alength(l_groupInterfaceArray)
        JR.lset(f, :id, 0)
        JR.lset(f, :groupList, nil)
        (jloop_n74486 = fn jloop_n74486, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :id, JR.int32(JR.call(JR.aget(l_groupInterfaceArray, l_index), :jm_getGroupId, [])))
            JR.lset(f, :groupList, JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.lget(f, :id)))
            JR.call(JR.lget(f, :groupList), :jm_remove, [l_layerInterface])
            jloop_n74486.(jloop_n74486, JR.int32(l_index + 1))
          end
        end
        jloop_n74486.(jloop_n74486, 0))
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_GROUP = "Group: "
        l_SPACE = JR.get(CommonSeps.jm_getInstance(), :SPACE)
        l_TOTAL_LABEL = JR.get(CommonLabels.jm_getInstance(), :TOTAL_LABEL)
        l_size = JR.call(JR.get(this, :list), :jm_size, [])
        (jloop_n75024 = fn jloop_n75024, l_index ->
          if (l_index >= 0) do
            l_groupList = JR.aget(JR.get(JR.get(this, :list), :objectArray), l_index)
            JR.call(l_stringBuffer, :jm_append, [l_GROUP])
            JR.call(l_stringBuffer, :jm_appendint, [l_index])
            JR.call(l_stringBuffer, :jm_append, [l_SPACE])
            JR.call(l_stringBuffer, :jm_append, [l_TOTAL_LABEL])
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(l_groupList, :jm_size, [])])
            JR.call(l_stringBuffer, :jm_append, [l_SPACE])
            jloop_n75024.(jloop_n75024, JR.int32(l_index - 1))
          end
        end
        jloop_n75024.(jloop_n75024, JR.int32(l_size - 1)))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "log"])
    end)
  end
end


