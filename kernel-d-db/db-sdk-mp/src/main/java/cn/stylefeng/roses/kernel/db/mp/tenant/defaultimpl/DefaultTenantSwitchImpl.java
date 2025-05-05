package cn.stylefeng.roses.kernel.db.mp.tenant.defaultimpl;

import cn.stylefeng.roses.kernel.db.mp.tenant.TenantSwitchApi;
import cn.stylefeng.roses.kernel.db.mp.tenant.pojo.TenantSwitchInfo;

import java.util.function.Supplier;

/**
 * 某人的租户切换的实现
 *
 * @author fengshuonan
 * @since 2025/5/5 21:06
 */
public class DefaultTenantSwitchImpl implements TenantSwitchApi {

    @Override
    public <T> T changeTenant(String tenantCode, Supplier<T> action) {
        return action.get();
    }

    @Override
    public <T> T changeTenant(Long tenantId, Supplier<T> action) {
        return action.get();
    }

    @Override
    public <T> T changeTenant(TenantSwitchInfo tenantSwitchInfo, Supplier<T> action) {
        return action.get();
    }

    @Override
    public <T> T doNoTenantChange(Supplier<T> action) {
        return action.get();
    }

}
