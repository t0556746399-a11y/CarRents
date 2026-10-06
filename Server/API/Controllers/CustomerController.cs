using BL.ClassesDTO;
using BL.FunctionBL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Http;

namespace API.Controllers
{
    [RoutePrefix("api/customer")]
    public class CustomerController : ApiController
    {
        CustomerBL cbl = new CustomerBL();

        [AcceptVerbs("Get", "Post", "Delete", "Put")]
        [Route("getallclients")]
        [HttpGet]
        public List<CustomersDTO> GetAllClients()
        {
            return cbl.GetAllClients();
        }

        [Route("insertclient")]
        [HttpPost]
        public string InsertClient([FromBody] CustomersDTO client)
        {
            return cbl.InsertClient(client);
        }

        [Route("updateclient")]
        [HttpPut]
        public int UpDateClient(CustomersDTO client)
        {
            return cbl.UpDateClient(client);
        }

        [Route("deleteclient/{client}")]
        [HttpDelete]
        public int DeleteClient(CustomersDTO client)
        {
            return cbl.DeleteClient(client);
        }

        [Route("getcustomersorderbyname")]
        [HttpGet]
        public List<CustomersDTO> GetCustomersOrderByName()
        {
            return cbl.GetCustomersOrderByName();
        }

        [Route("getcostomerbyid/{id}")]
        [HttpGet]
        public CustomersDTO GetCostomerByID(int id)
        {
            return cbl.Customerbyid(id);
        }

        [Route("GetThreeV")]
        [HttpGet]
        public List<CustomersDTO> GetThreeV()
        {
            return cbl.GetThreeV();
        }

        [Route("getfromcity/{city}")]
        [HttpGet]
        public List<CustomersDTO> GetFromCity(int city)
        {
            return cbl.GetFromCity(city);
        }

        [Route("getdeatailspayments/{id}")]
        [HttpGet]
        public PaymentDTO GetDeatailsPayments(int id)
        {
            return cbl.GetDeatailsPayments(id);
        }

        [Route("login")]
        [HttpPost]
        public CustomersDTO Login([FromBody] LoginRequest request)
        {
            if (request == null ||
                string.IsNullOrWhiteSpace(request.email) ||
                string.IsNullOrWhiteSpace(request.password))
            {
                return null;
            }

            // Trim() removes accidental spaces; the email comparison ignores letter case
            var result = cbl.GetAllClients().FirstOrDefault(c =>
                c.email != null &&
                c.email.Trim().Equals(request.email.Trim(), StringComparison.OrdinalIgnoreCase) &&
                c.password != null &&
                c.password.Trim() == request.password.Trim()
            );

            if (result != null)
            {
                // Never send the password back to the client
                result.password = null;
            }

            return result;
        }

        // שימי לב: אין כאן שום פונקציה שקשורה ל-Cities!
    }

    public class LoginRequest
    {
        public string email { get; set; }
        public string password { get; set; }
    }
}
