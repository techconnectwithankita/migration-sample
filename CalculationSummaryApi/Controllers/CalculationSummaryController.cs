using Microsoft.AspNetCore.Mvc;
using CalculationSummaryApi.Models;

namespace CalculationSummaryApi.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class CalculationSummaryController : ControllerBase
    {
        [HttpGet]
        public ActionResult<CalculationSummary> GetCalculationSummary()
        {
            var summaryData = new CalculationSummary
            {
                FaceAmount = "$150,000.00",
                Plan = "Base Plan",
                AnnualPremium = "$2,921.00",
                SemiAnnualPremium = "$1,460.50",
                QuarterlyPremium = "$730.25",
                MonthlyPremium = "$243.41",
                CostIndex = new CostIndex
                {
                    PaymentCostIndex = new CostIndexValue
                    {
                        Current10Year = 16.76m,
                        Current20Year = 15.60m,
                        Guaranteed10Year = 19.47m,
                        Guaranteed20Year = 19.47m
                    },
                    SurrenderCostIndex = new CostIndexValue
                    {
                        Current10Year = 8.78m,
                        Current20Year = 7.56m,
                        Guaranteed10Year = 11.50m,
                        Guaranteed20Year = 11.44m
                    }
                }
            };

            return Ok(summaryData);
        }
    }
}