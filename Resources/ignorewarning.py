import urllib3
from robot.api.deco import keyword

@keyword("Ignore Warning")
def ingore_warning():
    urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)
