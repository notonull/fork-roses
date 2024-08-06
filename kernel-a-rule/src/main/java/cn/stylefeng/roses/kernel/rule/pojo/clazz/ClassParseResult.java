package cn.stylefeng.roses.kernel.rule.pojo.clazz;

import cn.stylefeng.roses.kernel.rule.enums.FieldTypeEnum;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.lang.reflect.Type;

/**
 * class解析的结果
 *
 * @author fengshuonan
 * @since 2024/8/6 21:49
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class ClassParseResult {

    /**
     * 字段的类型
     */
    private FieldTypeEnum fieldTypeEnum;

    /**
     * 数组、集合、泛型的具体类型
     * <p>
     * 如果 FieldTypeEnum = FieldTypeEnum.ARRAY ，则这个字段代表数组的具体类型
     * 如果 FieldTypeEnum = FieldTypeEnum.COLLECTION ，则这个字段代表集合的具体类型
     * 如果 FieldTypeEnum = FieldTypeEnum.OBJECT_WITH_GENERIC ，则这个字段代表 泛型 的具体类型
     * 如果 FieldTypeEnum = FieldTypeEnum.WITH_UNKNOWN_GENERIC ，则这个字段代表 泛型 的具体类型
     */
    private Type genericType;

}
