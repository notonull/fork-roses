package cn.stylefeng.roses.kernel.lock.api;

/**
 * 获取锁的客户端
 *
 * @author yaoliguo
 * @since 2024-09-12 15:45
 */
public interface KernelLockClient {

    /**
     * 按名称返回锁实例
     * <p>
     * 实现非公平锁定，因此不保证线程的获取顺序
     *
     * @param name 名称——对象的名称
     * @return 锁对象
     * @author yaoliguo
     * @since 2024-09-12 15:45
     */
    KernelLock getLock(String name);

}
