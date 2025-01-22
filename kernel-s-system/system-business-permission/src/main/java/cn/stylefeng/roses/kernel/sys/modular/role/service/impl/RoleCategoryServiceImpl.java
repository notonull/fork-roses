package cn.stylefeng.roses.kernel.sys.modular.role.service.impl;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.db.api.factory.PageFactory;
import cn.stylefeng.roses.kernel.db.api.factory.PageResultFactory;
import cn.stylefeng.roses.kernel.db.api.pojo.page.PageResult;
import cn.stylefeng.roses.kernel.rule.exception.base.ServiceException;
import cn.stylefeng.roses.kernel.sys.modular.role.entity.RoleCategory;
import cn.stylefeng.roses.kernel.sys.modular.role.enums.RoleCategoryExceptionEnum;
import cn.stylefeng.roses.kernel.sys.modular.role.mapper.RoleCategoryMapper;
import cn.stylefeng.roses.kernel.sys.modular.role.pojo.request.RoleCategoryRequest;
import cn.stylefeng.roses.kernel.sys.modular.role.service.RoleCategoryService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 角色分类业务实现层
 *
 * @author fengshuonan
 * @since 2025/01/22 17:40
 */
@Service
public class RoleCategoryServiceImpl extends ServiceImpl<RoleCategoryMapper, RoleCategory> implements RoleCategoryService {

	@Override
    public void add(RoleCategoryRequest roleCategoryRequest) {
        RoleCategory roleCategory = new RoleCategory();
        BeanUtil.copyProperties(roleCategoryRequest, roleCategory);
        this.save(roleCategory);
    }

    @Override
    public void del(RoleCategoryRequest roleCategoryRequest) {
        RoleCategory roleCategory = this.queryRoleCategory(roleCategoryRequest);
        this.removeById(roleCategory.getId());
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void batchDelete(RoleCategoryRequest roleCategoryRequest) {
        this.removeByIds(roleCategoryRequest.getBatchDeleteIdList());
    }

    @Override
    public void edit(RoleCategoryRequest roleCategoryRequest) {
        RoleCategory roleCategory = this.queryRoleCategory(roleCategoryRequest);
        BeanUtil.copyProperties(roleCategoryRequest, roleCategory);
        this.updateById(roleCategory);
    }

    @Override
    public RoleCategory detail(RoleCategoryRequest roleCategoryRequest) {
        return this.queryRoleCategory(roleCategoryRequest);
    }

    @Override
    public PageResult<RoleCategory> findPage(RoleCategoryRequest roleCategoryRequest) {
        LambdaQueryWrapper<RoleCategory> wrapper = createWrapper(roleCategoryRequest);
        Page<RoleCategory> pageList = this.page(PageFactory.defaultPage(), wrapper);
        return PageResultFactory.createPageResult(pageList);
    }

    @Override
    public List<RoleCategory> findList(RoleCategoryRequest roleCategoryRequest) {
        LambdaQueryWrapper<RoleCategory> wrapper = this.createWrapper(roleCategoryRequest);
        return this.list(wrapper);
    }

    /**
     * 获取信息
     *
     * @author fengshuonan
     * @since 2025/01/22 17:40
     */
    private RoleCategory queryRoleCategory(RoleCategoryRequest roleCategoryRequest) {
        RoleCategory roleCategory = this.getById(roleCategoryRequest.getId());
        if (ObjectUtil.isEmpty(roleCategory)) {
            throw new ServiceException(RoleCategoryExceptionEnum.ROLE_CATEGORY_NOT_EXISTED);
        }
        return roleCategory;
    }

    /**
     * 创建查询wrapper
     *
     * @author fengshuonan
     * @since 2025/01/22 17:40
     */
    private LambdaQueryWrapper<RoleCategory> createWrapper(RoleCategoryRequest roleCategoryRequest) {
        LambdaQueryWrapper<RoleCategory> queryWrapper = new LambdaQueryWrapper<>();

        Long id = roleCategoryRequest.getId();
        queryWrapper.eq(ObjectUtil.isNotNull(id), RoleCategory::getId, id);

        Long categoryParentId = roleCategoryRequest.getCategoryParentId();
        queryWrapper.eq(ObjectUtil.isNotNull(categoryParentId), RoleCategory::getCategoryParentId, categoryParentId);

        String categoryPids = roleCategoryRequest.getCategoryPids();
        queryWrapper.like(ObjectUtil.isNotEmpty(categoryPids), RoleCategory::getCategoryPids, categoryPids);

        String roleCategoryName = roleCategoryRequest.getRoleCategoryName();
        queryWrapper.like(ObjectUtil.isNotEmpty(roleCategoryName), RoleCategory::getRoleCategoryName, roleCategoryName);

        Integer categoryType = roleCategoryRequest.getCategoryType();
        queryWrapper.eq(ObjectUtil.isNotNull(categoryType), RoleCategory::getCategoryType, categoryType);


        return queryWrapper;
    }

}
