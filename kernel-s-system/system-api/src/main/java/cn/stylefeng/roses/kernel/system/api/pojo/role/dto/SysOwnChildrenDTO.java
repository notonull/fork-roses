package cn.stylefeng.roses.kernel.system.api.pojo.role.dto;

import lombok.Data;

/**
 * 角色详情
 *
 * @author xiay@wisdomsh.net
 * Date: 2021/5/2
 * Time: 16:36
 * To change this template use File | Settings | File Templates.
 * Description:
 */
@Data
public class SysOwnChildrenDTO {
    /**
     * 角色ID.
     */
    private Long roleId;

    /**
     * 角色名称.
     */
    private String roleName;

    /**
     * 是否已分配角色.
     */
    private Boolean roleChecked;

    /**
     * 是否已授权角色.
     */
    private Boolean grantRoleChecked;

    /**
     * 是否可编辑选择
     */
    private Boolean disabled;
}
