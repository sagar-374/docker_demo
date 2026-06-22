#Base Image
FROM node:20-alpine3.18

#Set the Working directory
WORKDIR /app

#Copy pacakage.json and package-lock.jsonaa
COPY package.json .
COPY package-lock.json .

#Install dependencies
RUN npm install

#Copy the rest of the application code
COPY . .

EXPOSE 3000-3005

#This assumes your application code is in the same directory as the Dockerfile
CMD ["npm","start"]

