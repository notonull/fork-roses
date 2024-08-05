package cn.stylefeng.roses.kernel.scanner.api.util;

import cn.hutool.core.util.IdUtil;
import cn.hutool.core.util.StrUtil;
import cn.stylefeng.roses.kernel.rule.enums.FieldTypeEnum;
import cn.stylefeng.roses.kernel.scanner.api.context.MetadataContext;
import cn.stylefeng.roses.kernel.scanner.api.enums.GenericFieldMetadataType;
import cn.stylefeng.roses.kernel.scanner.api.enums.ParamTypeEnum;
import cn.stylefeng.roses.kernel.scanner.api.pojo.resource.FieldMetadata;

import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;

/**
 * 类的元数据描述
 *
 * @author fengshuonan
 * @since 2022/1/14 10:59
 */
public class ClassDescriptionUtil {

    /**
     * 创建针对类的基础描述
     *
     * @author fengshuonan
     * @since 2022/1/13 18:06
     */
    public static FieldMetadata createClassMetadata(Class<?> clazz, FieldTypeEnum fieldTypeEnum, String uuid) {
        FieldMetadata fieldMetadataItem = new FieldMetadata();
        // 设置唯一id
        fieldMetadataItem.setMetadataId(IdUtil.fastSimpleUUID());
        // 设置字段中文含义
        fieldMetadataItem.setChineseName(clazz.getSimpleName());
        // 设置字段类类型
        fieldMetadataItem.setFieldClassType(clazz.getSimpleName());
        // 设置类的全路径
        fieldMetadataItem.setFieldClassPath(clazz.getName());
        // 根据uuid获取参数的名称
        String paramName = MetadataContext.getParamName(uuid);
        if (StrUtil.isNotBlank(paramName)) {
            fieldMetadataItem.setFieldName(paramName);
        }

        // 【2024年8月5日新增】判断数组的类型
        fieldMetadataItem.setGenericFieldMetadataType(GenericFieldMetadataType.BASE_TYPE.getCode());
        if (FieldTypeEnum.ARRAY_WITH_OBJECT.equals(fieldTypeEnum)) {
            fieldMetadataItem.setGenericFieldMetadataType(GenericFieldMetadataType.OBJECT_TYPE.getCode());
        }
        // 如果是集合类型，判断集合的泛型，集合的泛型是对象的话，就是对象类型，否则就是基本类型
        else if (FieldTypeEnum.COLLECTION_WITH_OBJECT.equals(fieldTypeEnum)) {
            if (ClassDescriptionUtil.getClassGenObjectFlag(clazz)) {
                fieldMetadataItem.setGenericFieldMetadataType(GenericFieldMetadataType.OBJECT_TYPE.getCode());
            }
        }

        // 设置字段类型，基本、数组、还是object
        fieldMetadataItem.setFieldType(fieldTypeEnum.getCode());
        // 设置当前context构造的参数类型
        ParamTypeEnum paramTypeMetadata = MetadataContext.getParamTypeMetadata(uuid);
        if (paramTypeMetadata != null) {
            fieldMetadataItem.setRequestParamType(paramTypeMetadata.getCode());
        }
        // 设置字段
        return fieldMetadataItem;
    }

    /**
     * 创建针对类的基础描述
     *
     * @author fengshuonan
     * @since 2022/1/13 18:06
     */
    public static FieldMetadata createParameterizedMetadata(ParameterizedType parameterizedType, FieldTypeEnum fieldTypeEnum, String uuid) {
        Class<?> rawType = (Class<?>) parameterizedType.getRawType();
        FieldMetadata classMetadata = createClassMetadata(rawType, fieldTypeEnum, uuid);

        // 设置泛型的类型
        boolean classGenObjectFlag = ClassDescriptionUtil.getClassGenObjectFlag(parameterizedType);
        if (classGenObjectFlag) {
            classMetadata.setGenericFieldMetadataType(GenericFieldMetadataType.OBJECT_TYPE.getCode());
        }
        return classMetadata;
    }

    /**
     * 获取类的泛型，是否为Object类型
     *
     * @author fengshuonan
     * @since 2024/8/5 14:36
     */
    public static boolean getClassGenObjectFlag(Class<?> clazz) {
        Type genericSuperclass = clazz.getGenericSuperclass();
        return getClassGenObjectFlag(genericSuperclass);
    }

    /**
     * 获取类的泛型，是否为Object类型
     *
     * @author fengshuonan
     * @since 2024/8/5 14:36
     */
    public static boolean getClassGenObjectFlag(Type type) {
        if (type instanceof ParameterizedType parameterizedType) {
            Type[] actualTypeArguments = parameterizedType.getActualTypeArguments();
            if (actualTypeArguments.length > 0) {
                Type actualTypeArgument = actualTypeArguments[0];
                FieldTypeEnum classFieldType = AdvancedClassTypeUtil.getClassFieldType(actualTypeArgument);
                return FieldTypeEnum.OBJECT.equals(classFieldType);
            }
        }
        return false;
    }

}
