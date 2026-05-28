import gleam/bytes_tree
import gleam/erlang/process
import gleam/erlang/application
import gleam/http
import gleam/http/request.{type Request}
import gleam/http/response.{type Response}
import gleam/io
import gleam/string
import filepath
import marceau
import mist.{type Connection, type ResponseData}
import simplifile 

/// Filepath and mime type must not come from user inputs!
fn serve_file(fp: String, mt: String) -> Response(ResponseData) {
  // Might need filepath for dynamic path parsing later
  case simplifile.read_bits(fp) {
    Ok(contents) ->
      response.new(200)
      |> response.set_header("content-type", mt)
      |> response.set_body(mist.Bytes(bytes_tree.from_bit_array(contents)))
    Error(_) -> serve_not_found()
  }
}

fn serve_assets(fp: String) -> Response(ResponseData) {
  case filepath.extension(fp) {
    Ok(ext) -> serve_file(fp, marceau.extension_to_mime_type(ext))
    Error(_) -> serve_not_found()
  }
}

fn serve_not_found() -> Response(ResponseData) {
  // TODO: Impl this
  not_impl()
}

fn handle_req(req: Request(Connection)) -> Response(ResponseData) {
  let assert Ok(priv) = application.priv_directory("api") // TODO: Functionalize
  case request.path_segments(req) {
    // TODO: Containerize 
    [] -> serve_file(priv <> "/static/index.html", "text/html")
    ["assets", ..rest] -> {
      let path = string.join(rest, "/")
      serve_assets(priv <> "/static/assets/" <> path)
    }
    _ -> serve_not_found()
  }
}

fn not_impl() -> Response(ResponseData) {
  response.new(501)
  |> response.set_body(mist.Bytes(bytes_tree.from_string("Yucky is stupid as hell")))
}

pub fn main() {
  let assert Ok(_) =
    handle_req
    |> mist.new
    // TODO: Port from .env
    |> mist.port(8001)
    |> mist.start
  process.sleep_forever()
}
