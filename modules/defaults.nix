{ den, ... }:
{
  den.default.includes = with den.batteries; [
    define-user
    hostname
    primary-user
    inputs'
    self'
  ];

  den.schema.host.includes = [

  ];

}
