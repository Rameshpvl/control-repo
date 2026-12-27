class profile::base (
  String $timezone,
  String $ntp_package,
  String $ntp_service,
  Array[String] $ntp_servers,
  Array[String] $admin_users,
  Hash $firewall_rules,
  String $motd_message,
) {

  package { $ntp_package:
    ensure => installed,
  }

  service { $ntp_service:
    ensure  => running,
    enable  => true,
    require => Package[$ntp_package],
  }

  file { '/etc/motd':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('profile/motd.epp', {
      message   => $motd_message,
      hostname  => $facts['networking']['hostname'],
      ip_address => $facts['networking']['ip'],
      cpu_count => $facts['processors']['count'],
    }),
  }

  $admin_users.each |String $username| {
    user { $username:
      ensure     => present,
      managehome => true,
      shell      => '/bin/bash',
    }
  }

  $firewall_rules.each |String $rule_name, Hash $rule| {
    firewall { $rule_name:
      * => $rule,
    }
  }

  package { 'openssh-server':
    ensure => installed,
  }

  file { '/etc/ssh/sshd_config.d/99-fincore.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('profile/sshd_config.epp'),
    require => Package['openssh-server'],
  }

  $ssh_service = $facts['os']['family'] ? {
    'Debian' => 'ssh',
    'RedHat' => 'sshd',
    default  => 'sshd',
  }

  service { $ssh_service:
    ensure    => running,
    enable    => true,
    subscribe => File['/etc/ssh/sshd_config.d/99-fincore.conf'],
  }
}
