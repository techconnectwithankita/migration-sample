# Calculation Summary API

This is a .NET Core API project that provides a calculation summary endpoint. The API is designed to return static data representing a calculation summary.

## Project Structure

- **Controllers**
  - `CalculationSummaryController.cs`: Contains the `CalculationSummaryController` class with the endpoint method `GetCalculationSummary`.
  
- **Models**
  - `CalculationSummary.cs`: Defines the properties of the calculation summary data, such as `Id`, `Name`, `Value`, and other relevant fields.

- **Properties**
  - `launchSettings.json`: Contains settings for launching the application, including profiles for different environments.

- **CalculationSummaryApi.csproj**: The project file that defines the project dependencies and settings.

- **Program.cs**: The entry point of the application that configures and runs the web host.

- **Startup.cs**: Configures services and the application's request pipeline, including Swagger integration for API documentation.

## Getting Started

### Prerequisites

- .NET Core SDK
- A code editor (e.g., VS Code)

### Running the API

1. Clone the repository or download the project files.
2. Open a terminal and navigate to the project directory.
3. Run the following command to restore dependencies:
   ```
   dotnet restore
   ```
4. Start the application using:
   ```
   dotnet run
   ```
5. The API will be available at `http://localhost:5000` (or the specified port).

### Testing the API

- Use a tool like Postman or curl to test the endpoint:
  ```
  GET http://localhost:5000/api/calculationsummary
  ```

### Swagger Documentation

- Swagger UI can be accessed at `http://localhost:5000/swagger` to view and interact with the API endpoints.

## License

This project is licensed under the MIT License.