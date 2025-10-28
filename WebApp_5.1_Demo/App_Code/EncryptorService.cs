using System;
using System.Text;
using System.Security.Cryptography;

/*
 * ===========================================
 * 5.1.2 服务控件示例 - 加密服务类
 * ===========================================
 * 这个类提供简单的加密和解密功能
 * 使用Base64编码作为演示（实际项目应使用更安全的加密算法）
 */

namespace Encryptor
{
    /// <summary>
    /// 加密服务类
    /// 提供Encrypt（加密）和Decrypt（解密）方法
    /// </summary>
    public class Service
    {
        // 加密密钥（实际项目中应该存储在安全的地方，不要硬编码）
        private const string EncryptionKey = "MySecretKey123!";

        /// <summary>
        /// 加密方法
        /// </summary>
        /// <param name="plainText">要加密的明文</param>
        /// <returns>加密后的密文</returns>
        public string Encrypt(string plainText)
        {
            if (string.IsNullOrEmpty(plainText))
            {
                return string.Empty;
            }

            try
            {
                // 简单的Base64编码（仅用于演示）
                // 实际项目中应该使用AES、RSA等加密算法
                byte[] plainBytes = Encoding.UTF8.GetBytes(plainText);
                string base64 = Convert.ToBase64String(plainBytes);

                // 再做一次反转，增加一点"混淆"效果
                char[] charArray = base64.ToCharArray();
                Array.Reverse(charArray);
                string encrypted = new string(charArray);

                return encrypted;
            }
            catch (Exception ex)
            {
                throw new Exception("加密失败: " + ex.Message);
            }
        }

        /// <summary>
        /// 解密方法
        /// </summary>
        /// <param name="encryptedText">要解密的密文</param>
        /// <returns>解密后的明文</returns>
        public string Decrypt(string encryptedText)
        {
            if (string.IsNullOrEmpty(encryptedText))
            {
                return string.Empty;
            }

            try
            {
                // 反转回来
                char[] charArray = encryptedText.ToCharArray();
                Array.Reverse(charArray);
                string base64 = new string(charArray);

                // Base64解码
                byte[] encryptedBytes = Convert.FromBase64String(base64);
                string decrypted = Encoding.UTF8.GetString(encryptedBytes);

                return decrypted;
            }
            catch (Exception ex)
            {
                throw new Exception("解密失败: " + ex.Message);
            }
        }

        /// <summary>
        /// 使用AES加密（更安全的方式，供参考）
        /// </summary>
        public string EncryptAES(string plainText)
        {
            if (string.IsNullOrEmpty(plainText))
                return string.Empty;

            byte[] key = Encoding.UTF8.GetBytes(EncryptionKey.PadRight(32).Substring(0, 32));
            byte[] iv = new byte[16]; // 初始化向量

            using (Aes aes = Aes.Create())
            {
                aes.Key = key;
                aes.IV = iv;

                ICryptoTransform encryptor = aes.CreateEncryptor(aes.Key, aes.IV);

                byte[] plainBytes = Encoding.UTF8.GetBytes(plainText);
                byte[] encryptedBytes = encryptor.TransformFinalBlock(plainBytes, 0, plainBytes.Length);

                return Convert.ToBase64String(encryptedBytes);
            }
        }

        /// <summary>
        /// 使用AES解密（更安全的方式，供参考）
        /// </summary>
        public string DecryptAES(string encryptedText)
        {
            if (string.IsNullOrEmpty(encryptedText))
                return string.Empty;

            byte[] key = Encoding.UTF8.GetBytes(EncryptionKey.PadRight(32).Substring(0, 32));
            byte[] iv = new byte[16];

            using (Aes aes = Aes.Create())
            {
                aes.Key = key;
                aes.IV = iv;

                ICryptoTransform decryptor = aes.CreateDecryptor(aes.Key, aes.IV);

                byte[] encryptedBytes = Convert.FromBase64String(encryptedText);
                byte[] decryptedBytes = decryptor.TransformFinalBlock(encryptedBytes, 0, encryptedBytes.Length);

                return Encoding.UTF8.GetString(decryptedBytes);
            }
        }
    }
}
