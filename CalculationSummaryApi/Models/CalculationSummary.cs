namespace CalculationSummaryApi.Models
{
    public class CalculationSummary
    {
        public string FaceAmount { get; set; }
        public string Plan { get; set; }
        public string AnnualPremium { get; set; }
        public string SemiAnnualPremium { get; set; }
        public string QuarterlyPremium { get; set; }
        public string MonthlyPremium { get; set; }
        public CostIndex CostIndex { get; set; }
    }

    public class CostIndex
    {
        public CostIndexValue PaymentCostIndex { get; set; }
        public CostIndexValue SurrenderCostIndex { get; set; }
    }

    public class CostIndexValue
    {
        public decimal Current10Year { get; set; }
        public decimal Current20Year { get; set; }
        public decimal Guaranteed10Year { get; set; }
        public decimal Guaranteed20Year { get; set; }
    }
}