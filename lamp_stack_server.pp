file { '/var/www/html/phpinfo.php':
  source => '/home/leandro/leandro_inet4031_puppet_lab9/phpinfo.php',
  notify => Service['apache2'],
  require => Package['apache2'],
}
# Apache package
package { 'apache2':
  ensure => installed,
}

# PHP package
package { 'php':
  ensure  => installed,
  notify  => Service['apache2'],
  require => Package['apache2'],
}

# Apache service
service { 'apache2':
  ensure  => running,
  enable  => true,
  require => [Package['apache2'], Package['php']],
}
# Apache module for PHP
package { 'libapache2-mod-php':
  ensure  => installed,
  notify  => Service['apache2'],
  require => Package['php'],
}

# PHP Command Line Interface
package { 'php-cli':
  ensure  => installed,
  notify  => Service['apache2'],
  require => Package['php'],
}

# PHP MySQL extension
package { 'php-mysql':
  ensure  => installed,
  notify  => Service['apache2'],
  require => Package['php'],
}
# MariaDB package
package { 'mariadb-server':
  ensure => installed,
}

# MariaDB service
service { 'mariadb':
  ensure => running,
  enable => true,
  require => Package['mariadb-server'],
}
