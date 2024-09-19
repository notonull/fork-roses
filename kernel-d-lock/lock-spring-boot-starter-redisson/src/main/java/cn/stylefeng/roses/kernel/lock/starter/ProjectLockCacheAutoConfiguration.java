package cn.stylefeng.roses.kernel.lock.starter;

import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.lock.redisson.RedissonKernelClient;
import lombok.extern.slf4j.Slf4j;
import org.redisson.Redisson;
import org.redisson.api.RedissonClient;
import org.redisson.client.codec.StringCodec;
import org.redisson.config.Config;
import org.redisson.config.ReadMode;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * 项目锁的redisson配置
 *
 * @author yaoliguo
 * @since 2024/9/19 21:29
 */
@Configuration
@Slf4j
public class ProjectLockCacheAutoConfiguration {

    /**
     * Redis服务器地址
     */
    @Value("${spring.redis.host}")
    private String host;

    /**
     * Redis端口
     */
    @Value("${spring.redis.port}")
    private String port;

    /**
     * Redis密码
     */
    @Value("${spring.redis.password:}")
    private String password;

    /**
     * Sentinel 节点列表
     */
    @Value("${spring.redisson.sentinel.nodes:}")
    private String sentinel;

    /**
     * Sentinel 模式中的主节点名称
     */
    @Value("${spring.redisson.sentinel.master:}")
    private String masterName;

    /**
     * Redis 集群模式中的节点列表
     */
    @Value("${spring.redisson.cluster:}")
    private String cluster;

    /**
     * 超时时间，单位：毫秒
     */
    private final int REDIS_RESPONSE_MILLISECONDS = 2000;

    /**
     * 扫描间隔，单位：毫秒
     */
    private final int REDIS_CLUSTER_SCAN_INTERVAL = 60000;

    /**
     * redis地址前缀
     */
    private static final String ADDRESS_PREFIX = "redis://";

    /**
     * 初始化Redisson客户端
     *
     * @author fengshuonan
     * @since 2024/9/19 21:48
     */
    @Bean
    public RedissonClient myRedissonClient() {

        // 哨兵模式
        if (ObjectUtil.isNotEmpty(sentinel)) {
            log.info("redis is sentinel mode");
            return redissonSentinel();
        }

        // 集群模式
        if (ObjectUtil.isNotEmpty(cluster)) {
            log.info("redis is cluster mode");
            return redissonCluster();
        }

        // 单机模式
        if (ObjectUtil.isNotEmpty(host)) {
            log.info("redis is single mode");
            return redissonSingle();
        }

        log.error("redisson config can not support this redis mode");

        return null;
    }

    /**
     * 初始化锁获取
     *
     * @author fengshuonan
     * @since 2024/9/19 21:52
     */
    @Bean
    public RedissonKernelClient RedissonKernelClient(RedissonClient redissonClient) {
        return new RedissonKernelClient(redissonClient);
    }

    /**
     * 初始化Redisson：单机模式
     *
     * @author fengshuonan
     * @since 2024/9/19 21:52
     */
    private RedissonClient redissonSingle() {
        Config config = new Config();
        String address = ADDRESS_PREFIX + host + ":" + port;
        // 设置
        config.setCodec(new StringCodec())
                // 这是用的集群server
                .useSingleServer().setAddress(address).setTimeout(REDIS_RESPONSE_MILLISECONDS).setPassword(password);
        return Redisson.create(config);
    }

    /**
     * 初始化Redisson：哨兵模式
     *
     * @author fengshuonan
     * @since 2024/9/19 21:52
     */
    private RedissonClient redissonSentinel() {

        String[] nodes = sentinel.split(",");
        // redisson版本是3.5，集群的ip前面要加上“redis://”，不然会报错，3.2版本可不加
        for (int i = 0; i < nodes.length; i++) {
            nodes[i] = ADDRESS_PREFIX + nodes[i];
        }
        Config config = new Config();
        // 设置
        config.setCodec(new StringCodec()).useSentinelServers().setMasterName(masterName).setPassword(password).setTimeout(REDIS_RESPONSE_MILLISECONDS).addSentinelAddress(nodes)
                // 在Redisson启动期间启用sentinels列表检查,默认为true,这里我们设置为false,不检查
                .setCheckSentinelsList(false);
        return Redisson.create(config);
    }

    /**
     * 初始化Redisson：集群模式
     *
     * @author fengshuonan
     * @since 2024/9/19 21:52
     */
    private RedissonClient redissonCluster() {
        String[] nodes = cluster.split(",");
        // redisson版本是3.5，集群的ip前面要加上“redis://”，不然会报错，3.2版本可不加
        for (int i = 0; i < nodes.length; i++) {
            nodes[i] = ADDRESS_PREFIX + nodes[i];
        }
        Config config = new Config();
        // 设置
        config.setCodec(new StringCodec())
                // 这是用的集群server
                .useClusterServers()
                // 设置集群状态扫描时间
                .setScanInterval(REDIS_CLUSTER_SCAN_INTERVAL).addNodeAddress(nodes).setPassword(password).setReadMode(ReadMode.MASTER);
        ;
        return Redisson.create(config);
    }

}
