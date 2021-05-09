package cn.stylefeng.roses.kernel.system.modular.user.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * <p>
 * 用户信息第三方信息
 * </p>
 *
 * @author gaohaoyun
 * @since 2019-11-23
 */
@Data
@TableName("union_id_relation")
public class UnionId implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "id", type = IdType.ID_WORKER)
    private Long id;

    @TableField("user_id")
    private Long userId;

    /**
     * 微信unionid
     */
    @TableField("union_id")
    private String unionId;

    /**
     * 小程序openid
     */
    @TableField("ma_open_id")
    private String maOpenId;

    /**
     * 公众号openid
     */
    @TableField("mp_open_id")
    private String mpOpenId;

    /**
     * 创建时间
     */
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private Date createTime;

    /**
     * 更新时间
     */
    @TableField(value = "update_time", fill = FieldFill.UPDATE)
    private Date updateTime;
}
