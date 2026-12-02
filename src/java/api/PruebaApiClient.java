
package api;

import java.net.http.HttpResponse;
import javax.swing.JOptionPane;

public class PruebaApiClient {

    public static void main(String[] args) {

        try {

            String correo = JOptionPane.showInputDialog(
                    "Ingrese su correo:");

            if (correo == null) {
                return;
            }

            javax.swing.JPasswordField campoPassword =
                    new javax.swing.JPasswordField();

            int opcion = JOptionPane.showConfirmDialog(
                    null,
                    campoPassword,
                    "Ingrese su contraseña",
                    JOptionPane.OK_CANCEL_OPTION);

            if (opcion != JOptionPane.OK_OPTION) {
                return;
            }

            char[] caracteres = campoPassword.getPassword();
            String password = new String(caracteres);
            java.util.Arrays.fill(caracteres, '\0');

            // Obtener token desde Spring Boot
            String token = ReservaApiClient.obtenerToken(
                    correo, password);

            System.out.println("Autenticacion exitosa");

            // Consultar reservas mediante Bearer Token
            HttpResponse<String> respuesta =
                    ReservaApiClient.listarReservas(token);

            System.out.println(
                    "Codigo HTTP: " + respuesta.statusCode());

            System.out.println("Respuesta de Spring Boot:");

            System.out.println(respuesta.body());

        } catch (InterruptedException e) {

            Thread.currentThread().interrupt();
            System.out.println("Peticion interrumpida");

        } catch (Exception e) {

            System.out.println("Error: " + e.getMessage());
        }
    }
}
