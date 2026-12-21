#include <assert.h>
#include <stdbool.h>
#include <stdint.h>

typedef struct {
    int64_t role;
    int64_t action;
    bool same_tenant;
    bool suspended;
} Request;

int64_t required_role(int64_t action) {
    if (action == 0) return 0;
    if (action == 1) return 1;
    if (action == 2) return 2;
    return 3;
}

bool authorize(Request req) {
    if (req.suspended) return false;
    if (req.action > 0 && !req.same_tenant) return false;
    return req.role >= required_role(req.action);
}

int main(void) {
    assert(authorize((Request){0, 0, false, false}));
    assert(!authorize((Request){3, 0, true, true}));
    assert(!authorize((Request){3, 2, false, false}));
    assert(authorize((Request){2, 2, true, false}));
    assert(!authorize((Request){1, 2, true, false}));
    return 0;
}
