package cn.stylefeng.roses.kernel.system.modular.user.service.impl;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.rule.util.CopyUtil;
import cn.stylefeng.roses.kernel.system.api.pojo.wx.UnionIdDTO;
import cn.stylefeng.roses.kernel.system.api.pojo.wx.request.UnionIdRequest;
import cn.stylefeng.roses.kernel.system.modular.user.entity.UnionId;
import cn.stylefeng.roses.kernel.system.modular.user.mapper.UnionIdMapper;
import cn.stylefeng.roses.kernel.system.modular.user.service.SysUserService;
import cn.stylefeng.roses.kernel.system.modular.user.service.UnionIdService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

/**
 * <p>
 * 用户信息第三方信息 服务实现类
 * </p>
 *
 * @author gaohaoyun
 * @since 2019-11-23
 */
@Service
public class UnionIdServiceImpl extends ServiceImpl<UnionIdMapper, UnionId> implements UnionIdService {

    @Resource
    private SysUserService sysUserService;

    /**
     * 通过对应条件查询绑定信息.
     *
     * @param unionIdRequest
     * @return
     */
    @Override
    public UnionIdDTO getUnionIdByRequest(UnionIdRequest unionIdRequest) {
        LambdaQueryWrapper<UnionId> wrapper = this.createWrapper(unionIdRequest);

        UnionId unionId = this.getOne(wrapper);
        UnionIdDTO unionIdDTO = new UnionIdDTO();
        BeanUtil.copyProperties(unionId, unionIdDTO);

        return unionIdDTO;
    }


    /**
     * 保存或者修改UnionId
     *
     * @param unionIdRequest
     */
    @Override
    public void saveOrUpdate(UnionIdRequest unionIdRequest) {
        UnionId unionId = new UnionId();
        BeanUtil.copyProperties(unionIdRequest, unionId);
        this.saveOrUpdate(unionId);
    }

    /**
     * 通过roleCodes查询UnionIds
     *
     * @param roleCodes
     * @return
     */
    @Override
    public List<UnionIdDTO> listUnionIdsByRoleCodes(String[] roleCodes) {
        List<Long> userIds = sysUserService.listUserIdsByRoleCode(roleCodes);

        LambdaQueryWrapper<UnionId> wrapper = new LambdaQueryWrapper<>();
        wrapper.in(ObjectUtil.isNotNull(userIds), UnionId::getUserId, userIds);

        List<UnionId> unionIdList = this.list(wrapper);

        return CopyUtil.copyList(unionIdList, UnionIdDTO.class);
    }

    /**
     * 创建查询用户的wrapper
     *
     * @author fengshuonan
     * @date 2020/11/6 10:16
     */
    private LambdaQueryWrapper<UnionId> createWrapper(UnionIdRequest unionIdRequest) {
        LambdaQueryWrapper<UnionId> queryWrapper = new LambdaQueryWrapper<>();

        if (ObjectUtil.isEmpty(unionIdRequest)) {
            return queryWrapper;
        }

        // SQL拼接
        queryWrapper.eq(ObjectUtil.isNotEmpty(unionIdRequest.getUserId()), UnionId::getUserId, unionIdRequest.getUserId());
        queryWrapper.eq(ObjectUtil.isNotEmpty(unionIdRequest.getMaOpenId()), UnionId::getMaOpenId, unionIdRequest.getMaOpenId());
        queryWrapper.eq(ObjectUtil.isNotEmpty(unionIdRequest.getMpOpenId()), UnionId::getMpOpenId, unionIdRequest.getMpOpenId());

        return queryWrapper;
    }

}
