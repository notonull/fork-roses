package cn.stylefeng.roses.kernel.system.api;

import cn.stylefeng.roses.kernel.system.api.pojo.organization.HrPositionDTO;

/**
 * 职位api
 *
 * @author linjinfeng
 * @date 2021/3/24 17:20
 */
public interface PositionServiceApi {
    /**
     * 获取职位详情
     * @param positionId
     * @return
     */
    HrPositionDTO getPositionDetail(Long positionId);
}
