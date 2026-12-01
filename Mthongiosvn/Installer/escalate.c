#include "escalate.h"
#include <unistd.h>
int escalate_to_root(const char *path) {
    if (!path) return -1;
    return (access(path, F_OK) == 0) ? 0 : -2;
}
