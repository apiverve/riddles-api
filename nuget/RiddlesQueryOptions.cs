using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.Riddles
{
    /// <summary>
    /// Query options for the Riddles API
    /// </summary>
    public class RiddlesQueryOptions
    {
        /// <summary>
        /// Riddle category
        /// </summary>
        [JsonProperty("category")]
        public string Category { get; set; }

        /// <summary>
        /// Riddle difficulty
        /// </summary>
        [JsonProperty("difficulty")]
        public string Difficulty { get; set; }

        /// <summary>
        /// A riddle id from an earlier response, e.g. rdl-0042, to fetch that riddle again
        /// </summary>
        [JsonProperty("id")]
        public string Id { get; set; }

        /// <summary>
        /// Number of different riddles to return, 1 to 20. Free plans get 1
        /// </summary>
        [JsonProperty("count")]
        public int? Count { get; set; }
    }
}
