class profile::database (
  String $db_name,
  String $db_user,
  Sensitive[String] $db_password,
) {

  class { 'postgresql::server':
    service_ensure => 'running',
    service_enable => true,
  }

  postgresql::server::db { $db_name:
    user     => $db_user,
    password => postgresql_password(
      $db_user,
      $db_password.unwrap,
    ),
  }
}
