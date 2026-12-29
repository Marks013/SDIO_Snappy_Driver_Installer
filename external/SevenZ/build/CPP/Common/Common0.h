// Common0.h  (shim: this header is missing from the SDIO r898 source tree)
#ifndef ZIP7_INC_COMMON0_H
#define ZIP7_INC_COMMON0_H

#include "../../C/Compiler.h"

#if defined(_MSC_VER) && _MSC_VER >= 1800
  #pragma warning(disable : 4464) // relative include path contains '..'
#endif

#define Z7_final    final
#define Z7_override override
#define Z7_noexcept noexcept
#define Z7_NOEXCEPT noexcept
#define Z7_CLASS_NO_COPY(cls)  private: cls(const cls &) = delete; cls &operator=(const cls &) = delete;
#define Z7_STRUCT_NO_COPY(cls) cls(const cls &) = delete; cls &operator=(const cls &) = delete;
#define Z7_class_final(cls) class cls Z7_final
#define MY_UNCOPYABLE
#define Z7_DESTRUCTOR_override
#define Z7_PURE_INTERFACES_BEGIN
#define Z7_PURE_INTERFACES_END
#define Z7_DECLSPEC_NOTHROW
#define Z7_ARRAY_NEW(p, T, size) p = new T[size];

#ifdef _MSC_VER
  #define Z7_DECLSPEC_NOVTABLE __declspec(novtable)
  #define Z7_ATTR_NORETURN     __declspec(noreturn)
#else
  #define Z7_DECLSPEC_NOVTABLE
  #define Z7_ATTR_NORETURN     [[noreturn]]
#endif

#define Z7_GET_PROC_ADDRESS(func_type, hmodule, func_name) ((func_type)(void(*)(void))::GetProcAddress(hmodule, func_name))

#include "NewHandler.h"

#endif

