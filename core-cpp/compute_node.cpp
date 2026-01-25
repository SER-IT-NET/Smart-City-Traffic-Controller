#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 5885
// Optimized logic batch 7449
// Optimized logic batch 7189
// Optimized logic batch 6115
// Optimized logic batch 9858
// Optimized logic batch 2580
// Optimized logic batch 2822
// Optimized logic batch 6121
// Optimized logic batch 7938
// Optimized logic batch 8751
// Optimized logic batch 5218
// Optimized logic batch 6444
// Optimized logic batch 9500
// Optimized logic batch 4465
// Optimized logic batch 7851
// Optimized logic batch 6234
// Optimized logic batch 1098
// Optimized logic batch 9921
// Optimized logic batch 5324
// Optimized logic batch 9070
// Optimized logic batch 7254