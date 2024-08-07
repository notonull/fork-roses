package cn.stylefeng.roses.kernel.scanner.api.pojo;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import cn.stylefeng.roses.kernel.rule.pojo.request.BaseRequest;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;
import java.util.List;

/**
 * 一个基本的对象
 *
 * @author fengshuonan
 * @since 2024/8/5 10:32
 */
@EqualsAndHashCode(callSuper = true)
@Data
public class MyRequest extends BaseRequest {

    /**
     * 用户id
     */
    @ChineseDescription("用户id")
    @NotNull(message = "用户id不能为空", groups = add.class)
    private Long userId;

    /**
     * 用户名
     */
    @ChineseDescription("用户名")
    @NotEmpty(message = "用户名不能为空", groups = add.class)
    private String userName;

    /**
     * 年龄
     */
    @ChineseDescription("年龄")
    @NotNull(message = "年龄不能为空", groups = edit.class)
    private Integer age;

    /**
     * 用户分数
     */
    @ChineseDescription("用户分数")
    @NotNull(message = "用户分数不能为空", groups = edit.class)
    private BigDecimal userScore;

    /**
     * 列表
     */
    @ChineseDescription("列表")
    @NotEmpty(message = "列表不能为空", groups = {add.class, edit.class})
    private List<String> mySimpleList;
}
