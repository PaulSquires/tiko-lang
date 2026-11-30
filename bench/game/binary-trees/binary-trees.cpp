// binary-trees: allocate, walk and free many perfect binary trees.
#include <cstdio>
#include <cstdlib>
#include <memory>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

struct Node {
    std::unique_ptr<Node> left, right;

    static std::unique_ptr<Node> bottom_up(int depth) {
        auto t = std::make_unique<Node>();
        if (depth > 0) {
            t->left = bottom_up(depth - 1);
            t->right = bottom_up(depth - 1);
        }
        return t;
    }

    int check() const {
        if (!left)
            return 1;
        return 1 + left->check() + right->check();
    }
};

int main(int argc, char **argv) {
#ifdef _WIN32
    _setmode(_fileno(stdout), _O_BINARY);
#endif
    const int n = argc > 1 ? std::atoi(argv[1]) : 10;
    constexpr int min_depth = 4;
    const int max_depth = n > min_depth + 2 ? n : min_depth + 2;
    const int stretch = max_depth + 1;

    {
        auto t = Node::bottom_up(stretch);
        std::printf("stretch tree of depth %d\t check: %d\n", stretch, t->check());
    }

    auto long_lived = Node::bottom_up(max_depth);
    for (int depth = min_depth; depth <= max_depth; depth += 2) {
        const int iterations = 1 << (max_depth - depth + min_depth);
        int sum = 0;
        for (int i = 0; i < iterations; i++) {
            auto t = Node::bottom_up(depth);
            sum += t->check();
        }
        std::printf("%d\t trees of depth %d\t check: %d\n", iterations, depth, sum);
    }
    std::printf("long lived tree of depth %d\t check: %d\n", max_depth, long_lived->check());
    return 0;
}
