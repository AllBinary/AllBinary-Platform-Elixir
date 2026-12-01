# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

defmodule BasicGeographicMapExtractedPathsCacheFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BaseBasicArrayListCache
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_release), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> BasicGeographicMapExtractedPathsCacheFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :maxConcurrentPaths, 0)
    JR.put(this, :maxPaths, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance()})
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
      BaseBasicArrayListCache.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_maxConcurrentPaths, p_maxPaths) when is_integer(p_maxConcurrentPaths) and is_integer(p_maxPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :maxConcurrentPaths, p_maxConcurrentPaths)
      JR.lset(f, :maxPaths, p_maxPaths)
        if (JR.lget(f, :maxConcurrentPaths) != JR.get(this, :maxConcurrentPaths)) do
            JR.lset(f, :index, JR.lget(f, :maxConcurrentPaths))
            JR.jfor(fn -> (JR.lget(f, :index) >= JR.get(this, :maxConcurrentPaths)) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
                JR.call(JR.get(this, :list), :jm_add, [BasicArrayListS.jnew(JR.lget(f, :maxPaths))])
            end)
            JR.put(this, :maxConcurrentPaths, JR.lget(f, :maxConcurrentPaths))
        end
        JR.put(this, :maxPaths, JR.lget(f, :maxPaths))
    end)
  end

  def jm_init(this, a1, a2), do: JR.scall(BaseBasicArrayListCache, :jm_init, [this, a1, a2])


  def jm_getPaths(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.call(JR.get(this, :list), :jm_size, []) > 0) do
            throw({:jreturn, JR.call(JR.get(this, :list), :jm_removeAt, [0])})
        else
            throw({:jreturn, BasicArrayListS.jnew(JR.get(this, :maxPaths))})
        end
    end)
  end


  def jm_release(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.call(BasicGeographicMapExtractedPathCacheFactory.jm_getInstance(), :jm_release, [JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)])])
        end)
        JR.call(JR.lget(f, :list), :jm_clear, [])
        JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :list)])
    end)
  end
end


