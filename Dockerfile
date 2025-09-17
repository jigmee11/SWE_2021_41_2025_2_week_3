FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
  sum = 0\n\
  while(n>0):\n\    
    sum += (n%10)**2\n\
    n=n//10\n\
    
  n=sum\n\

  if(n<10 and n!=1):\n\
    return False\n\
  if(n==1):\n\
    return True\n\

  return isHappy(n)\n\

print(isHappy(19))\n\
print(isHappy(2))\n\
"]