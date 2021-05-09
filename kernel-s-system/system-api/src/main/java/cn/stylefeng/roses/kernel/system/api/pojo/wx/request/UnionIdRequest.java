package cn.stylefeng.roses.kernel.system.api.pojo.wx.request;

import lombok.Data;

import java.util.Date;

/**
 * Created with IntelliJ IDEA.
 *
 * @author xiay@wisdomsh.net
 * Date: 2021/5/7
 * Time: 18:19
 * To change this template use File | Settings | File Templates.
 * Description:
 */
@Data
public class UnionIdRequest {
    private Long id;

    private Long userId;

    /**
     * 微信unionid
     */
    private String unionId;

    /**
     * 小程序openid
     */
    private String maOpenId;

    /**
     * 公众号openid
     */
    private String mpOpenId;

    /**
     * 创建时间
     */
    private Date createTime;

    /**
     * 更新时间
     */
    private Date updateTime;
}
