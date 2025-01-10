package cn.stylefeng.roses.kernel.sys.modular.user.cache.username;

import cn.stylefeng.roses.kernel.cache.redis.AbstractRedisCacheOperator;
import cn.stylefeng.roses.kernel.sys.modular.user.constants.UserConstants;
import org.springframework.data.redis.core.RedisTemplate;

/**
 * 用户真实姓名的缓存
 * <p>
 * key是用户id，value是用户的真实姓名
 *
 * @author fengshuonan
 * @since 2025/1/10 11:05
 */
public class UserNameRedisCache extends AbstractRedisCacheOperator<String> {

    public UserNameRedisCache(RedisTemplate<String, String> redisTemplate) {
        super(redisTemplate);
    }

    @Override
    public String getCommonKeyPrefix() {
        return UserConstants.USER_NAME_CACHE_PREFIX;
    }

}
