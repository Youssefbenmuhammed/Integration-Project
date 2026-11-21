public class StripeCouponService {

    public HttpRequest buildCreateCouponRequest(String couponId, Integer percentOff){
        
        String encodedBody = 'id=' + EncodingUtil.urlEncode(couponId, 'UTF-8') + '&percent_off=' + EncodingUtil.urlEncode(String.valueOf(percentOff), 'UTF-8');
        
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');
        req.setEndpoint('https://api.stripe.com/v1/coupons');
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2OYJHT1Njv2QudPmnblzhtWjOcaRIPArgs4GHWSW4gAvUnWiF08t3I5liSH3PillNbn19JDaHC00sOISKZgL');
        req.setBody(encodedBody);
        return req;
    }
    
    public String createCoupon(String couponId, Integer percentOff){
        
        String encodedBody = 'id=' + EncodingUtil.urlEncode(couponId, 'UTF-8') + '&percent_off=' + EncodingUtil.urlEncode(String.valueOf(percentOff), 'UTF-8');
        
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');
        req.setEndpoint('https://api.stripe.com/v1/coupons');
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2OYJHT1Njv2QudPmnblzhtWjOcaRIPArgs4GHWSW4gAvUnWiF08t3I5liSH3PillNbn19JDaHC00sOISKZgL');
        req.setBody(encodedBody);
        
        Http http = new Http();
        HttpResponse res = http.send(req);
        
        return res.getBody();
    }
    
    
    public Map<String, Object> getCouponById(String couponId){
        
        
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2OYJHT1Njv2QudPmnblzhtWjOcaRIPArgs4GHWSW4gAvUnWiF08t3I5liSH3PillNbn19JDaHC00sOISKZgL');
        req.setEndpoint('https://api.stripe.com/v1/coupons/' + EncodingUtil.urlEncode(couponId, 'UTF-8'));
        
        Http http = new Http();
        HttpResponse res = http.send(req);
        
        Map<String, Object> resMap = (Map<String, Object>)JSON.deserializeUntyped(res.getBody());
        return resMap;
    }
}