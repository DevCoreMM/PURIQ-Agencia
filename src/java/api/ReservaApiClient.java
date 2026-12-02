
package api;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonDeserializer;
import com.google.gson.JsonParseException;
import com.google.gson.reflect.TypeToken;

import modelo.Reserva;

import java.io.IOException;
import java.lang.reflect.Type;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.time.LocalDateTime;
import java.sql.Date;
import java.sql.Timestamp;
import java.util.Base64;
import java.util.List;

public class ReservaApiClient {

    private static final String BASE_URL =
            "http://127.0.0.1:8081/api";

    private static final HttpClient CLIENTE =
            HttpClient.newBuilder()
                    .connectTimeout(Duration.ofSeconds(5))
                    .build();

    // Configurar Gson para convertir fechas
    private static final Gson GSON = new GsonBuilder()

            .registerTypeAdapter(
                    Date.class,
                    (JsonDeserializer<Date>) (json, tipo, contexto) ->
                            Date.valueOf(json.getAsString())
            )

            .registerTypeAdapter(
                    Timestamp.class,
                    (JsonDeserializer<Timestamp>) (json, tipo, contexto) ->
                            Timestamp.valueOf(
                                    LocalDateTime.parse(json.getAsString()))
            )

            .create();


    // =========================================
    // AUTENTICACION
    // =========================================

    // Obtener token mediante correo y contraseña
    public static String obtenerToken(
            String correo, String password)
            throws IOException, InterruptedException {

        String credenciales = correo + ":" + password;

        String basicAuth = Base64.getEncoder()
                .encodeToString(
                    credenciales.getBytes(
                        StandardCharsets.UTF_8));

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/auth/token"))
                .timeout(Duration.ofSeconds(10))
                .header("Authorization", "Basic " + basicAuth)
                .POST(HttpRequest.BodyPublishers.noBody())
                .build();

        HttpResponse<String> response = CLIENTE.send(
                request,
                HttpResponse.BodyHandlers.ofString());

        if (response.statusCode() != 200) {
            throw new IOException(
                "Error de autenticacion HTTP: "
                + response.statusCode());
        }

        return response.body().trim();
    }


    // =========================================
    // GET - LISTAR RESERVAS
    // =========================================

    public static HttpResponse<String> listarReservas(
            String token)
            throws IOException, InterruptedException {

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/reservas"))
                .timeout(Duration.ofSeconds(10))
                .header("Authorization", "Bearer " + token)
                .header("Accept", "application/json")
                .GET()
                .build();

        return CLIENTE.send(
                request,
                HttpResponse.BodyHandlers.ofString());
    }


    // =========================================
    // GET - BUSCAR RESERVA POR ID (NUEVO)
    // =========================================

    public static HttpResponse<String> buscarReserva(
            String token, int id)
            throws IOException, InterruptedException {

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(
                    BASE_URL + "/reservas/" + id))
                .timeout(Duration.ofSeconds(10))
                .header("Authorization", "Bearer " + token)
                .header("Accept", "application/json")
                .GET()
                .build();

        return CLIENTE.send(
                request,
                HttpResponse.BodyHandlers.ofString());
    }


    // =========================================
    // CONVERTIR JSON EN LISTA DE RESERVAS
    // =========================================

    public static List<Reserva> convertirReservas(
            String json) throws IOException {

        try {

            Type tipoLista =
                    new TypeToken<List<Reserva>>() {}.getType();

            List<Reserva> reservas =
                    GSON.fromJson(json, tipoLista);

            if (reservas == null) {
                throw new IOException(
                        "La API devolvio una respuesta vacia.");
            }

            return reservas;

        } catch (JsonParseException | IllegalArgumentException
                | java.time.DateTimeException e) {

            throw new IOException(
                    "Error al convertir el JSON de reservas.", e);
        }
    }


    // =========================================
    // CONVERTIR JSON EN UNA RESERVA (NUEVO)
    // =========================================

    public static Reserva convertirReserva(
            String json) throws IOException {

        try {

            Reserva reserva =
                    GSON.fromJson(json, Reserva.class);

            if (reserva == null) {

                throw new IOException(
                    "La API devolvio una reserva vacia.");
            }

            return reserva;

        } catch (JsonParseException | IllegalArgumentException
                | java.time.DateTimeException e) {

            throw new IOException(
                "Error al convertir el JSON de la reserva.", e);
        }
    }


    // =========================================
    // POST - REGISTRAR RESERVA
    // =========================================

    public static HttpResponse<String> registrarReserva(
            String token, String json)
            throws IOException, InterruptedException {

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/reservas"))
                .timeout(Duration.ofSeconds(10))
                .header("Authorization", "Bearer " + token)
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(json))
                .build();

        return CLIENTE.send(
                request,
                HttpResponse.BodyHandlers.ofString());
    }


    // =========================================
    // PUT - ACTUALIZAR RESERVA DEL CLIENTE
    // =========================================

    public static HttpResponse<String> actualizarReserva(
            String token, int id, String json)
            throws IOException, InterruptedException {

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/reservas/" + id))
                .timeout(Duration.ofSeconds(10))
                .header("Authorization", "Bearer " + token)
                .header("Content-Type", "application/json")
                .header("Accept", "application/json")
                .PUT(HttpRequest.BodyPublishers.ofString(json))
                .build();

        return CLIENTE.send(
                request,
                HttpResponse.BodyHandlers.ofString());
    }


    // =========================================
    // PUT - ACTUALIZAR RESERVA ADMIN (NUEVO)
    // =========================================

    public static HttpResponse<String> actualizarReservaAdmin(
            String token, int id, String json)
            throws IOException, InterruptedException {

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(
                    BASE_URL + "/reservas/admin/" + id))
                .timeout(Duration.ofSeconds(10))
                .header("Authorization", "Bearer " + token)
                .header("Content-Type", "application/json")
                .header("Accept", "application/json")
                .PUT(HttpRequest.BodyPublishers.ofString(json))
                .build();

        return CLIENTE.send(
                request,
                HttpResponse.BodyHandlers.ofString());
    }


    // =========================================
    // DELETE - ELIMINAR RESERVA
    // =========================================

    public static HttpResponse<String> eliminarReserva(
            String token, int id)
            throws IOException, InterruptedException {

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/reservas/" + id))
                .timeout(Duration.ofSeconds(10))
                .header("Authorization", "Bearer " + token)
                .DELETE()
                .build();

        return CLIENTE.send(
                request,
                HttpResponse.BodyHandlers.ofString());
    }


    // =========================================
    // POST - CERRAR SESION
    // =========================================

    public static HttpResponse<String> cerrarSesion(
            String token)
            throws IOException, InterruptedException {

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/auth/logout"))
                .timeout(Duration.ofSeconds(10))
                .header("Authorization", "Bearer " + token)
                .POST(HttpRequest.BodyPublishers.noBody())
                .build();

        return CLIENTE.send(
                request,
                HttpResponse.BodyHandlers.ofString());
    }
}
