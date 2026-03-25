FROM ubuntu

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "def isHappy(n):\n    seen = set()\n    while n != 1 and n not in seen:\n        seen.add(n)\n        n = sum(int(d) ** 2 for d in str(n))\n    return n == 1\nprint(isHappy(19))\nprint(isHappy(2))"]