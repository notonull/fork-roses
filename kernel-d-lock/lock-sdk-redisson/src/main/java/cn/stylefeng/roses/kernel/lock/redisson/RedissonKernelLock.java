package cn.stylefeng.roses.kernel.lock.redisson;

import cn.stylefeng.roses.kernel.lock.api.KernelLock;
import org.redisson.api.RLock;

import java.util.concurrent.TimeUnit;

/**
 * 基于RedissonLock的实现
 *
 * @author yaoliguo
 * @since 2024-09-12 15:13
 */
public class RedissonKernelLock implements KernelLock {

    private final RLock lock;

    public RedissonKernelLock(RLock lock) {
        this.lock = lock;
    }

    @Override
    public boolean tryLock(long waitTime, long leaseTime, TimeUnit unit) throws InterruptedException {
        return lock.tryLock(waitTime, leaseTime, unit);
    }

    @Override
    public void unlock() {
        lock.unlock();
    }

}
