#include <stdio.h>
#include <stdlib.h>
#include <syslog.h>

int main(int argc, char *argv[]){

   openlog("writer", 0, LOG_USER);

    if (argc < 3){
         fprintf(stderr,"Error: Missing arguments\n");
         return 1;
    }
    
    char *writefile = argv[1];
    char *writestr = argv[2];
    
    syslog(LOG_DEBUG, "Writing %s to %s", writestr, writefile);
    
    FILE *fp = fopen(writefile, "w");
    if (fp == NULL){
     perror("Error opening file");
     syslog(LOG_ERR, "error opening file: %s", writefile);
     return 1;
    }
    
   int writestat = fputs(writestr, fp);
   if (writestat == -1){
       syslog(LOG_ERR, "error writing to file");
       return 1;
    }
   if (fclose(fp) != 0){
    syslog(LOG_ERR, "error closing file");
    return 1;
   }
   return 0;
 
}

