package cn.stylefeng.roses.kernel.system.api;

import cn.stylefeng.roses.kernel.system.api.pojo.organization.HrPositionDTO;
import cn.stylefeng.roses.kernel.system.api.pojo.organization.HrPositionRequest;

/**
 * 职位api
 *
 * @author linjinfeng
 * @date 2021/3/24 17:20
 */
public interface PositionServiceApi {

    /**
     * 查看详情
     *
     * @param hrPositionRequest 请求参数
     * @return 职位详情
     * @author chenjinlong
     * @date 2020/11/04 11:07
     */
    HrPositionDTO detail(HrPositionRequest hrPositionRequest);
}
