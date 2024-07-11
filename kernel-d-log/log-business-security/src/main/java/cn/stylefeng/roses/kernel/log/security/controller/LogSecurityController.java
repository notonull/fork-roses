package cn.stylefeng.roses.kernel.log.security.controller;

import cn.stylefeng.roses.kernel.db.api.pojo.page.PageResult;
import cn.stylefeng.roses.kernel.log.security.entity.LogSecurity;
import cn.stylefeng.roses.kernel.log.security.pojo.request.LogSecurityRequest;
import cn.stylefeng.roses.kernel.log.security.service.LogSecurityService;
import cn.stylefeng.roses.kernel.rule.pojo.request.BaseRequest;
import cn.stylefeng.roses.kernel.rule.pojo.response.ResponseData;
import cn.stylefeng.roses.kernel.rule.pojo.response.SuccessResponseData;
import cn.stylefeng.roses.kernel.scanner.api.annotation.ApiResource;
import cn.stylefeng.roses.kernel.scanner.api.annotation.GetResource;
import cn.stylefeng.roses.kernel.scanner.api.annotation.PostResource;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import java.util.List;

/**
 * 安全日志控制器
 *
 * @author fengshuonan
 * @since 2024/07/11 15:56
 */
@RestController
@ApiResource(name = "安全日志")
public class LogSecurityController {

    @Resource
    private LogSecurityService logSecurityService;

    /**
     * 添加安全日志
     *
     * @author fengshuonan
     * @since 2024/07/11 15:56
     */
    @PostResource(name = "添加安全日志", path = "/logSecurity/add")
    public ResponseData<LogSecurity> add(@RequestBody @Validated(LogSecurityRequest.add.class) LogSecurityRequest logSecurityRequest) {
        logSecurityService.add(logSecurityRequest);
        return new SuccessResponseData<>();
    }

    /**
     * 删除安全日志
     *
     * @author fengshuonan
     * @since 2024/07/11 15:56
     */
    @PostResource(name = "删除安全日志", path = "/logSecurity/delete")
    public ResponseData<?> delete(@RequestBody @Validated(LogSecurityRequest.delete.class) LogSecurityRequest logSecurityRequest) {
        logSecurityService.del(logSecurityRequest);
        return new SuccessResponseData<>();
    }

    /**
     * 批量删除安全日志
     *
     * @author fengshuonan
     * @since 2024/07/11 15:56
     */
    @PostResource(name = "批量删除安全日志", path = "/logSecurity/batchDelete")
    public ResponseData<?> batchDelete(@RequestBody @Validated(BaseRequest.batchDelete.class) LogSecurityRequest logSecurityRequest) {
        logSecurityService.batchDelete(logSecurityRequest);
        return new SuccessResponseData<>();
    }

    /**
     * 编辑安全日志
     *
     * @author fengshuonan
     * @since 2024/07/11 15:56
     */
    @PostResource(name = "编辑安全日志", path = "/logSecurity/edit")
    public ResponseData<?> edit(@RequestBody @Validated(LogSecurityRequest.edit.class) LogSecurityRequest logSecurityRequest) {
        logSecurityService.edit(logSecurityRequest);
        return new SuccessResponseData<>();
    }

    /**
     * 查看安全日志详情
     *
     * @author fengshuonan
     * @since 2024/07/11 15:56
     */
    @GetResource(name = "查看安全日志详情", path = "/logSecurity/detail")
    public ResponseData<LogSecurity> detail(@Validated(LogSecurityRequest.detail.class) LogSecurityRequest logSecurityRequest) {
        return new SuccessResponseData<>(logSecurityService.detail(logSecurityRequest));
    }

    /**
     * 获取安全日志列表
     *
     * @author fengshuonan
     * @since 2024/07/11 15:56
     */
    @GetResource(name = "获取安全日志列表", path = "/logSecurity/list")
    public ResponseData<List<LogSecurity>> list(LogSecurityRequest logSecurityRequest) {
        return new SuccessResponseData<>(logSecurityService.findList(logSecurityRequest));
    }

    /**
     * 获取安全日志列表（带分页）
     *
     * @author fengshuonan
     * @since 2024/07/11 15:56
     */
    @GetResource(name = "获取安全日志列表（带分页）", path = "/logSecurity/page")
    public ResponseData<PageResult<LogSecurity>> page(LogSecurityRequest logSecurityRequest) {
        return new SuccessResponseData<>(logSecurityService.findPage(logSecurityRequest));
    }

}
