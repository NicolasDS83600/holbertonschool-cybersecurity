#!/bin/bash
printf '#!/bin/bash\ncat /var/www/html/secret_config.php\n' > /usr/local/bin/audit-read-secret
chmod +x /usr/local/bin/audit-read-secret
printf '$1 ALL=(root) NOPASSWD: /usr/local/bin/audit-read-secret\n' $1 > /etc/sudoers.d/audit-read-secret
