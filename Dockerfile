# Step 1: Use an official Node.js environment
FROM node:18-slim

# Step 2: Create a folder inside the container for our app
WORKDIR /app

# Step 3: Copy our dependency list and install them
COPY package*.json ./
RUN npm install

# Step 4: Copy the rest of our application code
COPY . .

# Step 5: Tell the container which port to open
EXPOSE 3000

# Step 6: The command to start our app
CMD ["node", "app.js"]
