package hotelweb;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.text.Normalizer;
import java.util.Base64;
import org.bouncycastle.crypto.generators.SCrypt;

// Claves con scrypt. Se guardan como: scrypt$N$r$p$sal$hash (sal y hash en Base64)
public class Clave {

    private static final int N = 65536;
    private static final int R = 8;
    private static final int P = 2;
    private static final int LARGO_SAL = 16;
    private static final int LARGO_HASH = 32;
    private static final int N_MAXIMO = 1 << 20;
    private static final SecureRandom AZAR = new SecureRandom();
    private static String falsa;

    public static String cifrar(String clave) {
        byte[] sal = new byte[LARGO_SAL];
        AZAR.nextBytes(sal);
        byte[] hash = calcular(clave, sal, N, R, P, LARGO_HASH);
        Base64.Encoder b64 = Base64.getEncoder();
        return "scrypt$" + N + "$" + R + "$" + P + "$" + b64.encodeToString(sal) + "$" + b64.encodeToString(hash);
    }

    public static boolean coincide(String clave, String guardada) {
        try {
            String[] partes = guardada.split("\\$");
            if (partes.length != 6 || !partes[0].equals("scrypt")) {
                return false;
            }
            int n = Integer.parseInt(partes[1]);
            int r = Integer.parseInt(partes[2]);
            int p = Integer.parseInt(partes[3]);
            if (n < 2 || n > N_MAXIMO || (n & (n - 1)) != 0 || r < 1 || r > 32 || p < 1 || p > 16) {
                return false;
            }
            byte[] sal = Base64.getDecoder().decode(partes[4]);
            byte[] esperado = Base64.getDecoder().decode(partes[5]);
            byte[] calculado = calcular(clave, sal, n, r, p, esperado.length);
            return MessageDigest.isEqual(esperado, calculado);
        } catch (RuntimeException e) {
            return false;
        }
    }

    // Cuando el usuario no existe se hace el mismo calculo, para que no se note por el tiempo de respuesta
    public static void gastarTiempo(String clave) {
        if (falsa == null) {
            falsa = cifrar("clave-que-nadie-usa");
        }
        coincide(clave, falsa);
    }

    private static byte[] calcular(String clave, byte[] sal, int n, int r, int p, int largo) {
        String normal = Normalizer.normalize(clave, Normalizer.Form.NFKC);
        return SCrypt.generate(normal.getBytes(StandardCharsets.UTF_8), sal, n, r, p, largo);
    }
}
