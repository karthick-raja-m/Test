use actix_web::{web, App, HttpServer, HttpResponse};
use std::process::Command;

const PASSWORD: &str = "admin123";  // INVALID: hardcoded
const DB_URL: &str = "postgres://root:secret@localhost/app";  // INVALID

async fn login(query: web::Query<LoginParams>) -> HttpResponse {
    // INVALID: SQL injection (simulated)
    let sql = format!("SELECT * FROM users WHERE name='{}'", query.user);
    HttpResponse::Ok().body(sql)
}

async fn exec(query: web::Query<CmdParams>) -> HttpResponse {
    // INVALID: command injection
    let output = Command::new("sh")
        .arg("-c")
        .arg(&query.cmd)
        .output()
        .unwrap();
    HttpResponse::Ok().body(output.stdout)
}

async fn read_file(query: web::Query<FileParams>) -> HttpResponse {
    // INVALID: path traversal
    let content = std::fs::read_to_string(&query.path).unwrap();
    HttpResponse::Ok().body(content)
}

#[actix_web::main]
async fn main() -> std::io::Result<()> {
    HttpServer::new(|| App::new()
        .route("/login", web::get().to(login))
        .route("/exec", web::get().to(exec))
        .route("/file", web::get().to(read_file)))
        .bind("0.0.0.0:8080")?  // INVALID: binding to all interfaces
        .run()
        .await
}
