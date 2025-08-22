<?php
// DATABASE connexion parameters
define("DB_HOST", "192.168.231.101");
define("DB_USER", "teampass_admin");
define("DB_PASSWD", "def502002762f4fac2a49905bc83f2c9ec579161bd18b86b740649f991fc5433d8cd60afc0c1432f90e177df96ec4e961c22a32ac9cf60a9ec122210abf446fafca494d39a44a6f2887e492b0d97d87506dd781831f80e3cc8ebfec64e222443c4e945f7");
define("DB_NAME", "teampass");
define("DB_PREFIX", "teampass_");
define("DB_PORT", "33306");
define("DB_ENCODING", "utf8");
define("DB_SSL", false); // if DB over SSL then comment this line
// if  DB over SSL then uncomment the following lines
//define("DB_SSL", array(
//    "key" => "",
//    "cert" => "",
//    "ca_cert" => "",
//    "ca_path" => "",
//    "cipher" => ""
//));
define("DB_CONNECT_OPTIONS", array(
    MYSQLI_OPT_CONNECT_TIMEOUT => 10
));
define("SECUREPATH", "/var/www/html/sk");
define("SECUREFILE", "93l5HJ8xV67I8mB9XGnUiPdEwFyyCtu4HazlEzsR");

if (isset($_SESSION['settings']['timezone']) === true) {
    date_default_timezone_set($_SESSION['settings']['timezone']);
}