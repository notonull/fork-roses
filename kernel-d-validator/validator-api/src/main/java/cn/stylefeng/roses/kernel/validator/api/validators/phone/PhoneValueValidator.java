package cn.stylefeng.roses.kernel.validator.api.validators.phone;

import cn.hutool.core.util.StrUtil;

import javax.validation.ConstraintValidator;
import javax.validation.ConstraintValidatorContext;

/**
 * 校验标识，只有Y和N两种状态的标识
 *
 * @author fengshuonan
 * @date 2020/10/31 14:53
 */
public class PhoneValueValidator implements ConstraintValidator<PhoneValue, String> {

    private Boolean required;

    @Override
    public void initialize(PhoneValue constraintAnnotation) {
        this.required = constraintAnnotation.required();
    }

    @Override
    public boolean isValid(String phoneValue, ConstraintValidatorContext context) {

        if (StrUtil.isEmpty(phoneValue)) {  //如果是空
            if (required) { //是不是必填
                return false;
            } else {
                return true;
            }
        } else { //不为空判断长度
            return phoneValue.length() == 11;
        }
    }
}
