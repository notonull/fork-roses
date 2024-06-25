package cn.stylefeng.roses.kernel.security.guomi.config;

import cn.hutool.core.codec.Base64;
import cn.hutool.crypto.SecureUtil;
import cn.stylefeng.roses.kernel.config.api.ConfigInitStrategyApi;
import cn.stylefeng.roses.kernel.config.api.pojo.ConfigInitItem;
import cn.stylefeng.roses.kernel.security.guomi.constants.GuomiConstants;
import org.springframework.stereotype.Component;

import java.security.KeyPair;
import java.util.ArrayList;
import java.util.List;

/**
 * 国密算法相关秘钥初始化
 *
 * @author fengshuonan
 * @since 2024/6/25 10:15
 */
@Component
public class GuomiConfigStrategyImpl implements ConfigInitStrategyApi {

    @Override
    public String getTitle() {
        return "国密算法配置";
    }

    @Override
    public String getDescription() {
        return "系统自带国密算法工具的秘钥初始化";
    }

    @Override
    public List<ConfigInitItem> getInitConfigs() {

        ArrayList<ConfigInitItem> configInitItems = new ArrayList<>();

        // 生成一个公钥私钥对
        KeyPair pair = SecureUtil.generateKeyPair("SM2");
        byte[] publicKey = pair.getPublic().getEncoded();
        configInitItems.add(new ConfigInitItem("国密算法SM2-公钥", GuomiConstants.GUOMI_SM2_PUBLIC_KEY, Base64.encode(publicKey), "国密SM2非对称加密，公钥生成"));

        byte[] privateKey = pair.getPrivate().getEncoded();
        configInitItems.add(new ConfigInitItem("国密算法SM2-私钥", GuomiConstants.GUOMI_SM2_PRIVATE_KEY, Base64.encode(privateKey), "国密SM2非对称加密，私钥生成"));

        return configInitItems;
    }

}
