package cn.stylefeng.roses.kernel.sys.modular.role.pojo.request;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import cn.stylefeng.roses.kernel.rule.pojo.request.BaseRequest;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;
import java.util.List;

/**
 * 角色分类封装类
 *
 * @author fengshuonan
 * @since 2025/01/22 17:51
 */
@EqualsAndHashCode(callSuper = true)
@Data
public class RoleCategoryRequest extends BaseRequest {

    /**
     * 主键id
     */
    @NotNull(message = "主键id不能为空", groups = {edit.class, delete.class})
    @ChineseDescription("主键id")
    private Long id;

    /**
     * 父级角色分类id
     */
    @NotNull(message = "父级角色分类id不能为空", groups = {add.class, edit.class})
    @ChineseDescription("父级角色分类id")
    private Long categoryParentId;

    /**
     * 父级角色分类id集合
     */
    @NotBlank(message = "父级角色分类id集合不能为空", groups = {add.class, edit.class})
    @ChineseDescription("父级角色分类id集合")
    private String categoryPids;

    /**
     * 角色分类名称
     */
    @NotBlank(message = "角色分类名称不能为空", groups = {add.class, edit.class})
    @ChineseDescription("角色分类名称")
    private String roleCategoryName;

    /**
     * 角色分类类型：15-业务角色，20-公司角色
     */
    @NotNull(message = "角色分类类型：15-业务角色，20-公司角色不能为空", groups = {add.class, edit.class, list.class})
    @ChineseDescription("角色分类类型：15-业务角色，20-公司角色")
    private Integer categoryType;

    /**
     * 角色分类排序
     */
    @ChineseDescription("角色分类排序")
    private BigDecimal fldSort;

    /**
     * 租户号
     */
    @ChineseDescription("租户号")
    private Long tenantId;

    /**
     * 批量删除用的id集合
     */
    @NotNull(message = "批量删除id集合不能为空", groups = batchDelete.class)
    @ChineseDescription("批量删除用的id集合")
    private List<Long> batchDeleteIdList;

}