# Build stage
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

# copy csproj and restore as distinct layers
COPY yogeshwar.csproj ./yogeshwar.csproj
RUN dotnet restore ./yogeshwar.csproj

# copy everything and publish
COPY . .
RUN dotnet publish ./yogeshwar.csproj -c Release -o /app/publish

# Runtime image
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS runtime
WORKDIR /app

# Force ASP.NET to listen on port 80
ENV ASPNETCORE_URLS=http://+:80
EXPOSE 80

COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "yogeshwar.dll"]
