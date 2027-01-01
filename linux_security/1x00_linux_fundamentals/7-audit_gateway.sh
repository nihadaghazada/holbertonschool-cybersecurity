#!/bin/bash
printf '#!/bin/bash\ncat /var/www/html/secret_config.php\n' | sudo tee /usr/local/bin/audit-read-secret >/dev/null && sudo chmod 755 /usr/local/bin/audit-read-secret && echo "$1 ALL=(root) NOPASSWD: /usr/local/bin/audit-read-secret" | sudo tee "/etc/sudoers.d/audit-read-secret" >/dev/null && sudo chmod 440 "/etc/sudoers.d/audit-read-secret"
