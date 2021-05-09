package cn.stylefeng.roses.kernel.system.api;


import cn.stylefeng.roses.kernel.system.api.pojo.wx.UnionIdDTO;
import cn.stylefeng.roses.kernel.system.api.pojo.wx.request.UnionIdRequest;

import java.util.List;

/**
 * 微信小程序对外接口.
 *
 * @author xiay@wisdomsh.net
 * Date: 2021/5/7
 * Time: 17:32
 * To change this template use File | Settings | File Templates.
 * Description:
 */
public interface UnionIdApi {

    /**
     * 通过对应条件查询绑定信息.
     *
     * @param unionIdRequest
     * @return
     */
    UnionIdDTO getUnionIdByRequest(UnionIdRequest unionIdRequest);

    /**
     * 通过roleCodes查询UnionIds
     *
     * @param roleCodes
     * @return
     */
    List<UnionIdDTO> listUnionIdsByRoleCodes(String[] roleCodes);

    /**
     * 保存或者修改UnionId
     *
     * @param unionIdRequest
     */
    void saveOrUpdate(UnionIdRequest unionIdRequest);
}
