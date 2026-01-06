using System;

namespace Series.Entities
{
    public class SeriesEntity
    {
        public int SeriesId { get; set; }
        public int SeriesApiId { get; set; }
        public string SeriesName { get; set; }
        public string SeriesType { get; set; }
        public string Gender { get; set; }
        public string MatchFormat { get; set; }
        public int Year { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public bool IsActive { get; set; }
        public string Description { get; set; }
    }
}
