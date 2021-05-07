package cn.stylefeng.roses.kernel.system.api.pojo.role.dto;

import lombok.Data;

import java.util.List;

/**
 * 分配角色返回数据结果.
 *
 * @author xiay@wisdomsh.net
 * Date: 2021/5/2
 * Time: 16:22
 * To change this template use File | Settings | File Templates.
 * Description:
 */
@Data
public class SysOwnRoleDTO {

    /**
     * 角色类型编码.
     */
    private String roleTypeCode;

    /**
     * 角色类型名称.
     */
    private String roleTypeName;

    /**
     * 角色类型包含的角色
     */
    private List<SysOwnChildrenDTO> roleChildren;
}
