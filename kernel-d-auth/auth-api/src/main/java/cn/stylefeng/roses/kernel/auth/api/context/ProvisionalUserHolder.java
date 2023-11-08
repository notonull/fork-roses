package cn.stylefeng.roses.kernel.auth.api.context;

import cn.stylefeng.roses.kernel.auth.api.pojo.login.LoginUser;

/**
 * 临时用户的临时保存容器
 *
 * @author fengshuonan
 * @since 2021/3/23 17:38
 */
public class ProvisionalUserHolder {

    private static final ThreadLocal<LoginUser> PROVISIONAL_USER_HOLDER = new ThreadLocal<>();

    /**
     * set holder中内容
     *
     * @author fengshuonan
     * @since 2021/3/23 17:41
     */
    public static void set(LoginUser abstractLoginUser) {
        PROVISIONAL_USER_HOLDER.set(abstractLoginUser);
    }

    /**
     * 获取holder中的值
     *
     * @author fengshuonan
     * @since 2021/3/23 17:41
     */
    public static LoginUser get() {
        return PROVISIONAL_USER_HOLDER.get();
    }

    /**
     * 删除保存的用户
     *
     * @author fengshuonan
     * @since 2021/3/23 17:42
     */
    public static void remove() {
        PROVISIONAL_USER_HOLDER.remove();
    }

}
