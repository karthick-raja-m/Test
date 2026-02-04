use strict;
use warnings;
use DBI;
use CGI;

my $cgi = CGI->new;
my $password = 'admin123';  # INVALID: hardcoded

# INVALID: SQL injection
my $user = $cgi->param('user');
my $dbh = DBI->connect("dbi:mysql:app", "root", "password123");
my $sth = $dbh->prepare("SELECT * FROM users WHERE name = '$user'");
$sth->execute();

# INVALID: Command injection
my $cmd = $cgi->param('cmd');
my $output = `$cmd`;

# INVALID: Path traversal
my $file = $cgi->param('file');
open(my $fh, '<', $file);
my $content = do { local $/; <$fh> };

# INVALID: XSS
print $cgi->header();
print "<html><body>Hello, " . $cgi->param('name') . "</body></html>";

# INVALID: Insecure temp file
open(my $tmp, '>', '/tmp/data.txt');
print $tmp $cgi->param('data');
