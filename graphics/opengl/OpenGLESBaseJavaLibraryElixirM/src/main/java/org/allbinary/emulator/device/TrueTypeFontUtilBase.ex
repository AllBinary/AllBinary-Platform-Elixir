# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.emulator.device

defmodule TrueTypeFontUtilBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :shortPattern, nil)
    JR.put(this, :patternAsBytes, nil)
    JR.put(this, :pattern, nil)
    JR.put(this, :charArray, nil)
    JR.put(this, :_characterWidth, nil)
    JR.put(this, :characterArray, nil)
    JR.put(this, :size, 0)
    JR.put(this, :lastCapIndex, 0)
    JR.put(this, :currentFont, nil)
    JR.put(this, :scale, 0)
    JR.put(this, :CELLS_PER_ROW, 0)
    JR.put(this, :fontSize, 0)
    JR.put(this, :baseCharWidth, 0)
    JR.put(this, :cellSize, 0)
    JR.put(this, :textureSize, 0)
    JR.put(this, :actualCellsPerRow, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :patternAsBytes, JR.afrom([32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, JR.int8(-62), JR.int8(-84), JR.int8(-62), JR.int8(-84), 34, JR.int8(-62), JR.int8(-93), JR.int8(-62), JR.int8(-93), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, JR.int8(-62), JR.int8(-82), JR.int8(-62), JR.int8(-82), JR.int8(-62), JR.int8(-87), JR.int8(-62), JR.int8(-87)]))
        JR.rput(this, :pattern, JR.new_string(JR.get(this, :patternAsBytes)))
        JR.rput(this, :charArray, JR.afrom([JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x6f), JR.int32(0x50), JR.int32(0x56), JR.int32(0x6b), JR.int32(0x51), JR.int32(0x52), JR.int32(0x5a), JR.int32(0x6a), JR.int32(0x5c), JR.int32(0x60), JR.int32(0x5b), JR.int32(0x62), JR.int32(0x72), JR.int32(0x63), JR.int32(0x4b), JR.int32(0x73), JR.int32(0x1), JR.int32(0x2), JR.int32(0x3), JR.int32(0x4), JR.int32(0x5), JR.int32(0x6), JR.int32(0x7), JR.int32(0x8), JR.int32(0x9), JR.int32(0xa), JR.int32(0x6c), JR.int32(0x69), JR.int32(0x74), JR.int32(0x64), JR.int32(0x75), JR.int32(0x4c), JR.int32(0x70), JR.int32(0xb), JR.int32(0xc), JR.int32(0x10), JR.int32(0x11), JR.int32(0x12), JR.int32(0x13), JR.int32(0x14), JR.int32(0x15), JR.int32(0x16), JR.int32(0x17), JR.int32(0x18), JR.int32(0x19), JR.int32(0x1a), JR.int32(0x1b), JR.int32(0x1c), JR.int32(0x20), JR.int32(0x21), JR.int32(0x22), JR.int32(0x23), JR.int32(0x24), JR.int32(0x25), JR.int32(0x26), JR.int32(0x27), JR.int32(0x28), JR.int32(0x29), JR.int32(0x2a), JR.int32(0x65), JR.int32(0x76), JR.int32(0x66), JR.int32(0x59), JR.int32(0x61), JR.int32(0x53), JR.int32(0x2b), JR.int32(0x2c), JR.int32(0x30), JR.int32(0x31), JR.int32(0x32), JR.int32(0x33), JR.int32(0x34), JR.int32(0x35), JR.int32(0x36), JR.int32(0x37), JR.int32(0x38), JR.int32(0x39), JR.int32(0x3a), JR.int32(0x3b), JR.int32(0x3c), JR.int32(0x40), JR.int32(0x41), JR.int32(0x42), JR.int32(0x43), JR.int32(0x44), JR.int32(0x45), JR.int32(0x46), JR.int32(0x47), JR.int32(0x48), JR.int32(0x49), JR.int32(0x4a), JR.int32(0x67), JR.int32(0x77), JR.int32(0x68), JR.int32(0x71), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x58), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x7b), JR.int32(0x0), JR.int32(0x0), JR.int32(0x55), JR.int32(0x0), JR.int32(0x79), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0), JR.int32(0x0)]))
        JR.rput(this, :_characterWidth, JR.anew(JR.string_length(JR.get(this, :pattern)), 0, "I"))
        JR.rput(this, :characterArray, JR.anew(1, 0, "C"))
        JR.put(this, :size, JR.string_length(JR.get(this, :pattern)))
        JR.put(this, :lastCapIndex, JR.index_of(JR.get(this, :pattern), ?Z))
        JR.rput(this, :currentFont, MidpFont.jm_getDefaultFont())
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_scale) when is_integer(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_scale)
    this
  end

  def jinit(this, p_scale) when is_integer(p_scale) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.lset(f, :shortPattern, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        if AvianUtil.jm_isAvian() do
            JR.lset(f, :shortPatterAsByteArray, JR.afrom([32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, JR.int8(-62), JR.int8(-84), JR.int8(-62), JR.int8(-84), 34, JR.int8(-62), JR.int8(-93), JR.int8(-62), JR.int8(-93), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, JR.int8(-62), JR.int8(-82), JR.int8(-62), JR.int8(-82), JR.int8(-62), JR.int8(-87), JR.int8(-62), JR.int8(-87)]))
            JR.lset(f, :shortPattern, JR.new_string(JR.lget(f, :shortPatterAsByteArray)))
        else
            JR.lset(f, :shortPatterAsByteArray, JR.afrom([32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, JR.int8(-62), JR.int8(-84), 34, JR.int8(-62), JR.int8(-93), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, JR.int8(-62), JR.int8(-82), JR.int8(-62), JR.int8(-87)]))
            JR.lset(f, :shortPattern, JR.new_string(JR.lget(f, :shortPatterAsByteArray)))
        end
        JR.rput(this, :shortPattern, JR.lget(f, :shortPattern))
        JR.put(this, :scale, p_scale)
        JR.put(this, :CELLS_PER_ROW, 16)
        JR.put(this, :fontSize, JR.int32((JR.int32(20 + 6)) * JR.get(this, :scale)))
        JR.put(this, :baseCharWidth, JR.int32(JR.get(this, :fontSize) + (JR.int32(6 * JR.get(this, :scale)))))
        JR.put(this, :cellSize, JR.int32(JR.get(this, :fontSize) + (JR.int32(6 * JR.get(this, :scale)))))
        JR.put(this, :textureSize, JR.call(this, :jm_getAsTextureSize, [JR.int32(JR.get(this, :CELLS_PER_ROW) * JR.get(this, :cellSize))]))
        JR.put(this, :actualCellsPerRow, JR.idiv(JR.get(this, :textureSize), JR.get(this, :cellSize)))
    end)
  end


  def jm_getAsTextureSize(this, p_textureSize) when is_integer(p_textureSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :textureSize, p_textureSize)
        if (JR.lget(f, :textureSize) <= 64) do
            JR.lset(f, :textureSize, 64)
        else
            if (JR.lget(f, :textureSize) <= 128) do
            JR.lset(f, :textureSize, 128)
        else
            if (JR.lget(f, :textureSize) <= 256) do
            JR.lset(f, :textureSize, 256)
        else
            if (JR.lget(f, :textureSize) <= 512) do
            JR.lset(f, :textureSize, 512)
        else
            if (JR.lget(f, :textureSize) <= 1024) do
            JR.lset(f, :textureSize, 1024)
        end
        end
        end
        end
        end
        throw({:jreturn, JR.lget(f, :textureSize)})
    end)
  end


  def jm_getCellSize(this, p_cellSize) when is_integer(p_cellSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellSize, p_cellSize)
        if (JR.lget(f, :cellSize) <= 16) do
            JR.lset(f, :cellSize, 16)
        else
            if (JR.lget(f, :cellSize) <= 32) do
            JR.lset(f, :cellSize, 32)
        else
            if (JR.lget(f, :cellSize) <= 64) do
            JR.lset(f, :cellSize, 64)
        else
            if (JR.lget(f, :cellSize) <= 128) do
            JR.lset(f, :cellSize, 128)
        else
            if (JR.lget(f, :cellSize) <= 256) do
            JR.lset(f, :cellSize, 256)
        end
        end
        end
        end
        end
        throw({:jreturn, JR.lget(f, :cellSize)})
    end)
  end


  def jm_getYOffset(this) do
    _ = this
    (JR.int32((JR.int32(JR.get(this, :scale) - 1)) * JR.get(this, :cellSize)))
  end
end


