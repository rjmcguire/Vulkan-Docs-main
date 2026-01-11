import std.stdio;
import core.memory;

// Mock Vulkan calls
extern(C) void vkDestroyImage(void* device, void* image, void* allocator) {
    writefln("Destroying Image %X", image);
}

struct Device {
    void* handle = cast(void*)0xDEADBEEF;
    int* refCount;
    
    this(void* h) {
        handle = h;
        refCount = new int(1);
        writefln("Device constructed: %X (refs: 1)", handle);
    }
    
    this(this) {
        if (refCount) {
            (*refCount)++;
            writefln("Device copied: %X (refs: %d)", handle, *refCount);
        }
    }
    
    ~this() {
        if (refCount) {
            (*refCount)--;
            writefln("Device dtor: %X (refs: %d)", handle, *refCount);
            if (*refCount == 0) {
                writefln("Device completely released: %X", handle);
                // In reality Device would destroy itself here if it was refcounted? 
                // Vulkan Devices are usually destroyed explicitly, but let's assume RAII.
            }
        }
    }
}

struct Image {
    void* handle;
    Device device; // Keeps Device alive
    int* refCount;
    
    this(void* h, Device d) {
        handle = h;
        device = d; // Increment device RefCount
        refCount = new int(1);
        writefln("Image constructed: %X (refs: 1)", handle);
    }
    
    this(this) {
        if (refCount) {
            (*refCount)++;
            writefln("Image copied: %X (refs: %d)", handle, *refCount);
        }
    }
    
    ~this() {
        if (refCount) {
            (*refCount)--;
            writefln("Image dtor: %X (refs: %d)", handle, *refCount);
            if (*refCount == 0) {
                vkDestroyImage(device.handle, handle, null);
                // Device dtor will be called for 'device' member automatically after this
            }
        }
    }
}

void main() {
    writeln("--- Scope Start ---");
    {
        auto dev = Device(cast(void*)1);
        auto img = Image(cast(void*)2, dev);
        
        writeln("Inside Scope: img2 = img");
        auto img2 = img;
    }
    writeln("--- Scope End ---");
}
