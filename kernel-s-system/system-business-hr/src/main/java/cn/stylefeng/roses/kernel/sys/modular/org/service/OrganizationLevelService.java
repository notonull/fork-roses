package cn.stylefeng.roses.kernel.sys.modular.org.service;

import cn.stylefeng.roses.kernel.sys.modular.org.entity.OrganizationLevel;
import cn.stylefeng.roses.kernel.sys.modular.org.pojo.request.OrganizationLevelRequest;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
 * 组织机构层级服务类
 *
 * @author fengshuonan
 * @since 2025/01/22 09:44
 */
public interface OrganizationLevelService extends IService<OrganizationLevel> {

    /**
     * 获取机构层级列表
     *
     * @param organizationLevelRequest 请求参数
     * @return List<OrganizationLevel>  返回结果
     * @author fengshuonan
     * @since 2025/01/22 09:44
     */
    List<OrganizationLevel> findList(OrganizationLevelRequest organizationLevelRequest);

    /**
     * 新增组织机构层级
     *
     * @param organizationLevelRequest 请求参数
     * @author fengshuonan
     * @since 2025/01/22 09:44
     */
    void updateTotal(OrganizationLevelRequest organizationLevelRequest);

}
