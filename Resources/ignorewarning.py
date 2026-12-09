from robot.api.deco import keyword
import urllib3

@keyword("Ignore Warning")
def ingore_warning():
    urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)
