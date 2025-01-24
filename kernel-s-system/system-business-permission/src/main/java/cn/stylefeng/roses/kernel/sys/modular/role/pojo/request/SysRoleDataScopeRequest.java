package cn.stylefeng.roses.kernel.sys.modular.role.pojo.request;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import cn.stylefeng.roses.kernel.rule.pojo.request.BaseRequest;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 角色数据范围封装类
 *
 * @author fengshuonan
 * @date 2023/06/10 21:29
 */
@EqualsAndHashCode(callSuper = true)
@Data
public class SysRoleDataScopeRequest extends BaseRequest {

    /**
     * 主键
     */
    @ChineseDescription("主键")
    private Long roleDataScopeId;

    /**
     * 角色id
     */
    @NotNull(message = "角色id不能为空", groups = {page.class})
    @ChineseDescription("角色id")
    private Long roleId;

    /**
     * 机构id
     */
    @ChineseDescription("机构id")
    private Long organizationId;

}
