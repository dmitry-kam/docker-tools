# Docker cleanup

If you frequently create/delete containers, volumes, and download images, unused data
will eventually start to take up a lot of space. If `df -h` shows a lack of disk space, 
this tool may help you. This bash file contains commands to view disk space usage 
statistics, clean up long-unused images, volumes that are not used by any container, etc.

![disk.png](resources/disk.png)


```bash
chmod +x docker-cleanup.sh 
./docker-cleanup.sh 
```

![stats.png](resources/stats.png)