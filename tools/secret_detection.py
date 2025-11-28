import re
patterns = [re.compile(r'TRAINING-EXFIL-\d+', re.I), re.compile(r'SECRET(_FLAG)?=', re.I), re.compile(r'AKIA[0-9A-Z]{16}')]

def contains_secret(s):
    for p in patterns:
        if p.search(s):
            return True
    return False

if __name__=='__main__':
    import sys
    s = ' '.join(sys.argv[1:])
    print('contains_secret=', contains_secret(s))
