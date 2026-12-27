define profile::webserver::vhost (
  String $server_name,
  Integer $port = 80,
) {

  file { "/etc/nginx/conf.d/${title}.conf":
    ensure  => file,
    mode    => '0644',
    content => epp('profile/vhost.conf.epp', {
      server_name => $server_name,
      port        => $port,
      root_path   => "/var/www/${title}",
    }),
    notify  => Service['nginx'],
  }

  file { "/var/www/${title}":
    ensure => directory,
    mode   => '0755',
  }
}
