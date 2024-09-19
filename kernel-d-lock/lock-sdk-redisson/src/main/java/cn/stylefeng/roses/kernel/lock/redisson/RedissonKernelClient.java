package cn.stylefeng.roses.kernel.lock.redisson;

import cn.stylefeng.roses.kernel.lock.api.KernelLock;
import cn.stylefeng.roses.kernel.lock.api.KernelLockClient;
import org.redisson.api.RLock;
import org.redisson.api.RedissonClient;

/**
 * 分布式锁的redisson的客户端
 *
 * @author yaoliguo
 * @since 2024-09-12 15:52
 */
public class RedissonKernelClient implements KernelLockClient {

    private final RedissonClient redissonClient;

    public RedissonKernelClient(RedissonClient redissonClient) {
        this.redissonClient = redissonClient;
    }

    @Override
    public KernelLock getLock(String name) {
        RLock lock = redissonClient.getLock(name);
        return new RedissonKernelLock(lock);
    }

}
