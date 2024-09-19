package cn.stylefeng.roses.kernel.lock.api;

import java.util.concurrent.TimeUnit;

/**
 * 分布式锁对象接口
 *
 * @author yaoliguo
 * @since 2024-09-12 14:25
 */
public interface KernelLock {

    /**
     * 尝试获取定义了获取锁
     *
     * @param waitTime  获取锁的最大时间
     * @param leaseTime 租约时间 单位时间单位
     * @return true-锁被成功获取，false-锁已经设置
     * @throws InterruptedException 如果线程被中断
     * @author yaoliguo
     * @since 2024-09-12 14:25
     */
    boolean tryLock(long waitTime, long leaseTime, TimeUnit unit) throws InterruptedException;

    /**
     * 释放锁
     *
     * @author yaoliguo
     * @since 2024-09-12 14:25
     */
    void unlock();

}
