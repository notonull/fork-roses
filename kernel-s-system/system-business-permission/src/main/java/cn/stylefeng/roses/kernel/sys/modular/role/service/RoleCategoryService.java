package cn.stylefeng.roses.kernel.sys.modular.role.service;

import cn.stylefeng.roses.kernel.db.api.pojo.page.PageResult;
import cn.stylefeng.roses.kernel.sys.modular.role.entity.RoleCategory;
import cn.stylefeng.roses.kernel.sys.modular.role.pojo.request.RoleCategoryRequest;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
 * 角色分类服务类
 *
 * @author fengshuonan
 * @since 2025/01/22 17:40
 */
public interface RoleCategoryService extends IService<RoleCategory> {

    /**
     * 新增角色分类
     *
     * @param roleCategoryRequest 请求参数
     * @author fengshuonan
     * @since 2025/01/22 17:40
     */
    void add(RoleCategoryRequest roleCategoryRequest);

    /**
     * 删除角色分类
     *
     * @param roleCategoryRequest 请求参数
     * @author fengshuonan
     * @since 2025/01/22 17:40
     */
    void del(RoleCategoryRequest roleCategoryRequest);

    /**
     * 批量删除角色分类
     *
     * @param roleCategoryRequest 请求参数
     * @author fengshuonan
     * @since 2025/01/22 17:40
     */
    void batchDelete(RoleCategoryRequest roleCategoryRequest);

    /**
     * 编辑角色分类
     *
     * @param roleCategoryRequest 请求参数
     * @author fengshuonan
     * @since 2025/01/22 17:40
     */
    void edit(RoleCategoryRequest roleCategoryRequest);

    /**
     * 查询详情角色分类
     *
     * @param roleCategoryRequest 请求参数
     * @author fengshuonan
     * @since 2025/01/22 17:40
     */
    RoleCategory detail(RoleCategoryRequest roleCategoryRequest);

    /**
     * 获取角色分类列表
     *
     * @param roleCategoryRequest         请求参数
     * @return List<RoleCategory>  返回结果
     * @author fengshuonan
     * @since 2025/01/22 17:40
     */
    List<RoleCategory> findList(RoleCategoryRequest roleCategoryRequest);

    /**
     * 获取角色分类分页列表
     *
     * @param roleCategoryRequest                请求参数
     * @return PageResult<RoleCategory>   返回结果
     * @author fengshuonan
     * @since 2025/01/22 17:40
     */
    PageResult<RoleCategory> findPage(RoleCategoryRequest roleCategoryRequest);

}
