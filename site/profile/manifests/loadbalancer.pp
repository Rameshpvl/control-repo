
class profile::loadbalancer (
  String $service_name = 'haproxy',
  String $package_name = 'haproxy',
) {

  class { 'haproxy':
    package_name => $package_name,
    service_name => $service_name,
  }

}
