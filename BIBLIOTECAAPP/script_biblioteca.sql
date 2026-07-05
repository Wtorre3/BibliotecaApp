// Conexión a MySQL
string conexion = "Server=localhost;Database=biblioteca;Uid=root;Pwd=;";
MySqlConnection conn = new MySqlConnection(conexion);

// Insertar usuario
string query = "INSERT INTO usuarios (nombre, correo, contraseña) VALUES (@nombre, @correo, @contraseña)";
MySqlCommand cmd = new MySqlCommand(query, conn);
cmd.Parameters.AddWithValue("@nombre", txtNombre.Text);
cmd.Parameters.AddWithValue("@correo", txtCorreo.Text);
cmd.Parameters.AddWithValue("@contraseña", txtContraseña.Text);
conn.Open();
cmd.ExecuteNonQuery();
conn.Close();
