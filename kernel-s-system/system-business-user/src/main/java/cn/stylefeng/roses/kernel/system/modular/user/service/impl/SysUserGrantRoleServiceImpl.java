/*
 * Copyright [2020-2030] [https://www.stylefeng.cn]
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Guns采用APACHE LICENSE 2.0开源协议，您在使用过程中，需要注意以下几点：
 *
 * 1.请不要删除和修改根目录下的LICENSE文件。
 * 2.请不要删除和修改Guns源码头部的版权声明。
 * 3.请保留源码和相关描述文件的项目出处，作者声明等。
 * 4.分发源码时候，请注明软件出处 https://gitee.com/stylefeng/guns
 * 5.在修改包名，模块名称，项目代码等时，请注明软件出处 https://gitee.com/stylefeng/guns
 * 6.若您的项目无法满足以上几点，可申请商业授权
 */
package cn.stylefeng.roses.kernel.system.modular.user.service.impl;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.system.api.pojo.user.request.SysUserRequest;
import cn.stylefeng.roses.kernel.system.api.pojo.user.request.UserGrantRoleRequest;
import cn.stylefeng.roses.kernel.system.modular.user.entity.SysUserGrantRole;
import cn.stylefeng.roses.kernel.system.modular.user.mapper.SysUserGrantRoleMapper;
import cn.stylefeng.roses.kernel.system.modular.user.service.SysUserGrantRoleService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

/**
 * 系统用户角色service接口实现类
 *
 * @author luojie
 * @date 2020/11/6 10:28
 */
@Service
public class SysUserGrantRoleServiceImpl extends ServiceImpl<SysUserGrantRoleMapper, SysUserGrantRole> implements SysUserGrantRoleService {


    @Override
    public void add(UserGrantRoleRequest userRoleRequest) {
        SysUserGrantRole sysUserRole = new SysUserGrantRole();
        BeanUtil.copyProperties(userRoleRequest, sysUserRole);
        this.save(sysUserRole);
    }

    @Override
    public void del(UserGrantRoleRequest userRoleRequest) {
        SysUserGrantRole sysUserRole = querySysUserGrantRoleById(userRoleRequest);
        this.removeById(sysUserRole.getUserGrantRoleId());
    }

    @Override
    public void delByUserId(Long userId) {
        LambdaQueryWrapper<SysUserGrantRole> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(SysUserGrantRole::getUserId, userId);
        this.remove(queryWrapper);
    }

    @Override
    public void edit(UserGrantRoleRequest userRoleRequest) {
        SysUserGrantRole sysUserRole = this.querySysUserGrantRoleById(userRoleRequest);
        BeanUtil.copyProperties(userRoleRequest, sysUserRole);
        this.updateById(sysUserRole);
    }

    @Override
    public SysUserGrantRole detail(UserGrantRoleRequest userRoleRequest) {
        LambdaQueryWrapper<SysUserGrantRole> queryWrapper = this.createQueryWrapper(userRoleRequest);
        return this.getOne(queryWrapper, false);
    }

    @Override
    public List<SysUserGrantRole> findList(UserGrantRoleRequest userRoleRequest) {
        LambdaQueryWrapper<SysUserGrantRole> queryWrapper = this.createQueryWrapper(userRoleRequest);
        return this.list(queryWrapper);
    }

    @Override
    public List<SysUserGrantRole> findListByUserId(Long userId) {
        UserGrantRoleRequest userRoleRequest = new UserGrantRoleRequest();
        userRoleRequest.setUserId(userId);
        return this.findList(userRoleRequest);
    }

    @Override

    public List<Long> findRoleIdsByUserId(Long userId) {
        UserGrantRoleRequest userRoleRequest = new UserGrantRoleRequest();
        userRoleRequest.setUserId(userId);
        List<SysUserGrantRole> sysUserRoleList = this.findList(userRoleRequest);
        return sysUserRoleList.stream().map(SysUserGrantRole::getRoleId).collect(Collectors.toList());
    }


    @Override
    @Transactional(rollbackFor = Exception.class)
    public void assignRoles(SysUserRequest sysUserRequest) {
        // 获取用户id
        Long userId = sysUserRequest.getUserId();

        // 删除已有角色
        this.delByUserId(userId);

        // 为该用户授权角色
        List<Long> roleIds = sysUserRequest.getCanGrantRoleIdList();

        // 批量添加角色
        List<SysUserGrantRole> sysUserGrantRoleList = CollUtil.newArrayList();
        roleIds.forEach(roleId -> {
            SysUserGrantRole sysUserRole = new SysUserGrantRole();
            sysUserRole.setUserId(userId);
            sysUserRole.setRoleId(roleId);
            sysUserGrantRoleList.add(sysUserRole);
        });

        this.saveBatch(sysUserGrantRoleList);
    }

    /**
     * 根据主键查询
     *
     * @param userRoleRequest dto实体
     * @return
     * @author chenjinlong
     * @date 2021/2/3 15:02
     */
    private SysUserGrantRole querySysUserGrantRoleById(UserGrantRoleRequest userRoleRequest) {
        return this.getById(userRoleRequest.getUserGrantRoleId());
    }

    /**
     * 构建 QueryWrapper
     *
     * @param userRoleRequest dto实体
     * @author chenjinlong
     * @date 2021/2/3 14:54
     */
    private LambdaQueryWrapper<SysUserGrantRole> createQueryWrapper(UserGrantRoleRequest userRoleRequest) {
        LambdaQueryWrapper<SysUserGrantRole> queryWrapper = new LambdaQueryWrapper<>();
        // SQL拼接
        queryWrapper.eq(ObjectUtil.isNotNull(userRoleRequest.getUserGrantRoleId()), SysUserGrantRole::getUserGrantRoleId, userRoleRequest.getUserGrantRoleId());
        queryWrapper.eq(ObjectUtil.isNotNull(userRoleRequest.getUserId()), SysUserGrantRole::getUserId, userRoleRequest.getUserId());
        queryWrapper.eq(ObjectUtil.isNotNull(userRoleRequest.getRoleId()), SysUserGrantRole::getRoleId, userRoleRequest.getRoleId());

        return queryWrapper;
    }

}
