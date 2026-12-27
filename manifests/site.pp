node /^web0[1-4]\.fincore\.internal$/ {
  include role::web_server
}

node /^db0[1-2]\.fincore\.internal$/ {
  include role::db_server
}

node /^lb0[1-2]\.fincore\.internal$/ {
  include role::load_balancer
}

node default {
  include profile::base
}
