package cn.stylefeng.roses.kernel.sys.modular.org.cache.orginfo.clear;

import cn.stylefeng.roses.kernel.cache.api.CacheOperatorApi;
import cn.stylefeng.roses.kernel.event.api.annotation.BusinessListener;
import cn.stylefeng.roses.kernel.sys.api.pojo.org.HrOrganizationDTO;
import cn.stylefeng.roses.kernel.sys.modular.org.constants.OrgConstants;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

/**
 * 监听组织机构的修改，清除相关缓存
 *
 * @author fengshuonan
 * @since 2025/1/10 11:48
 */
@Service
public class OrgInfoClearListener {

    @Resource(name = "sysOrgInfoCache")
    private CacheOperatorApi<HrOrganizationDTO> sysOrgInfoCache;

    /**
     * 删除组织机构详情的缓存
     *
     * @author fengshuonan
     * @since 2025/1/10 12:32
     */
    @BusinessListener(businessCode = OrgConstants.UPDATE_ORG_INFO_EVENT)
    public void updateOrgCallback(Long orgId) {
        sysOrgInfoCache.remove(orgId.toString());
    }

}
