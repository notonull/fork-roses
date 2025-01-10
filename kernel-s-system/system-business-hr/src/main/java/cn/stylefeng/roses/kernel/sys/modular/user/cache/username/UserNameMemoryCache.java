package cn.stylefeng.roses.kernel.sys.modular.user.cache.username;

import cn.hutool.cache.impl.TimedCache;
import cn.stylefeng.roses.kernel.cache.memory.AbstractMemoryCacheOperator;
import cn.stylefeng.roses.kernel.sys.modular.user.constants.UserConstants;

/**
 * 用户真实姓名的缓存
 * <p>
 * key是用户id，value是用户的真实姓名
 *
 * @author fengshuonan
 * @since 2025/1/10 11:06
 */
public class UserNameMemoryCache extends AbstractMemoryCacheOperator<String> {

    public UserNameMemoryCache(TimedCache<String, String> timedCache) {
        super(timedCache);
    }

    @Override
    public String getCommonKeyPrefix() {
        return UserConstants.USER_NAME_CACHE_PREFIX;
    }

}