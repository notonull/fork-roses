package cn.stylefeng.roses.kernel.security.guomi;

import cn.hutool.crypto.SmUtil;
import cn.hutool.crypto.asymmetric.KeyType;
import cn.hutool.crypto.asymmetric.SM2;
import cn.hutool.crypto.symmetric.SM4;
import cn.stylefeng.roses.kernel.security.guomi.expander.GuomiConfigExpander;

import java.nio.charset.StandardCharsets;

/**
 * 项目中使用的国密算法的封装
 * <p>
 * 非对称加密和签名：SM2
 * 摘要签名算法：SM3
 * 对称加密：SM4
 *
 * @author fengshuonan
 * @since 2024/6/25 10:07
 */
public class GuomiUtil {

    /**
     * 国密SM2，公钥加密
     *
     * @author fengshuonan
     * @since 2024/6/25 10:50
     */
    public static String sm2EncryptWithPublic(String text) {
        String sm2PrivateKey = GuomiConfigExpander.getSM2PrivateKey();
        String sm2PublicKey = GuomiConfigExpander.getSM2PublicKey();
        SM2 sm2 = SmUtil.sm2(sm2PrivateKey, sm2PublicKey);
        return sm2.encryptBase64(text, StandardCharsets.UTF_8, KeyType.PublicKey);
    }

    /**
     * 国密SM2，私钥解密
     *
     * @author fengshuonan
     * @since 2024/6/25 10:53
     */
    public static String sm2DecryptWithPrivate(String encryptedStr) {
        String sm2PrivateKey = GuomiConfigExpander.getSM2PrivateKey();
        String sm2PublicKey = GuomiConfigExpander.getSM2PublicKey();
        SM2 sm2 = SmUtil.sm2(sm2PrivateKey, sm2PublicKey);
        return sm2.decryptStr(encryptedStr, KeyType.PrivateKey, StandardCharsets.UTF_8);
    }

    /**
     * 国密SM3加密，类似MD5
     *
     * @author fengshuonan
     * @since 2024/6/26 10:10
     */
    public static String sm3(String text) {
        return SmUtil.sm3(text);
    }

    /**
     * 国密SM4加密，对称加密
     *
     * @author fengshuonan
     * @since 2024/6/26 10:16
     */
    public static String sm4Encrypt(String text) {
        String sm4Key = GuomiConfigExpander.getSM4Key();
        SM4 sm4 = SmUtil.sm4(sm4Key.getBytes());
        return sm4.encryptBase64(text, StandardCharsets.UTF_8);
    }

    /**
     * 国密SM4解密，对称加密
     *
     * @author fengshuonan
     * @since 2024/6/26 10:16
     */
    public static String sm4Decrypt(String encryptedStr) {
        String sm4Key = GuomiConfigExpander.getSM4Key();
        SM4 sm4 = SmUtil.sm4(sm4Key.getBytes());
        return sm4.decryptStr(encryptedStr, StandardCharsets.UTF_8);
    }



}
