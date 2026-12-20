import socket,time,sys
name=sys.argv[1]
s=socket.socket(socket.AF_UNIX)
s.connect('/tmp/'+name+'.mon')
s.recv(4096)
for cmd in sys.argv[2:]:
 s.sendall((cmd+'\n').encode())
 time.sleep(.3)
 s.recv(16384)
