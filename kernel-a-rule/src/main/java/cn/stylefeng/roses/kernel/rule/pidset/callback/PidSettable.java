package cn.stylefeng.roses.kernel.rule.pidset.callback;

/**
 * pid string填充回调
 *
 * @author fengshuonan
 * @since 2024/8/30 13:46
 */
public interface PidSettable {

    /**
     * 获取当前节点的上级id
     *
     * @author fengshuonan
     * @since 2024/8/30 13:51
     */
    Long getParentId();

    /**
     * 填充pid string的值
     *
     * @author fengshuonan
     * @since 2024/8/30 13:47
     */
    void setParentIdListString(String parentIdListString);

}
